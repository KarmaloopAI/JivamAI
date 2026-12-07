#!/usr/bin/env bash
# Jivam installer for macOS and Linux (Ubuntu and other x86_64 distributions)
# Usage: curl -fsSL https://jivamai.com/install.sh | bash
#
# Mirrored from KarmaloopAI/Jivam's scripts/install.sh. Do not edit here: change it in that
# repo and run scripts/sync-website-installers.js there.
set -euo pipefail

JIVAM_COLOR='\033[0;35m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BOLD='\033[1m'
NC='\033[0m'

log()    { echo -e "${JIVAM_COLOR}▸${NC} $*"; }
ok()     { echo -e "${GREEN}✓${NC} $*"; }
warn()   { echo -e "${YELLOW}⚠${NC}  $*"; }
error()  { echo -e "${RED}✗${NC} $*" >&2; }
header() { echo -e "\n${BOLD}${JIVAM_COLOR}$*${NC}\n"; }

# ─────────────────────────────────────────────────────────────────────────────
header "Jivam Installer"
echo "  This will install Jivam on this computer."
echo ""

# ── 1. Check OS ──────────────────────────────────────────────────────────────
OS="$(uname -s)"
if [[ "$OS" != "Darwin" && "$OS" != "Linux" ]]; then
  error "Unsupported OS: $OS. Use install.ps1 on Windows."
  exit 1
fi

# ── 2. Node.js ───────────────────────────────────────────────────────────────
header "Step 1 of 3 — Node.js"

# nvm refuses `nvm use`/`nvm install` outright if ~/.npmrc pins a `prefix`
# and/or `globalconfig` (common if the user previously ran a manual
# `npm config set prefix ...`, e.g. from a Homebrew Node setup, or already
# has another version manager configured) — it dies with "nvm_die_on_prefix"
# before installing anything. Strip those two keys first so nvm can actually
# manage the Node version instead of getting stuck on this. Back up the
# original file rather than deleting anything outright.
sanitize_npmrc_for_nvm() {
  if [ -f "$HOME/.npmrc" ] && grep -qE '^(prefix|globalconfig)[[:space:]]*=' "$HOME/.npmrc" 2>/dev/null; then
    warn "Removing prefix/globalconfig from ~/.npmrc (incompatible with nvm) — backed up to ~/.npmrc.bak"
    sed -i.bak -E '/^(prefix|globalconfig)[[:space:]]*=/d' "$HOME/.npmrc"
  fi
}

install_node_mac() {
  log "Installing Node.js via nvm..."
  export NVM_DIR="$HOME/.nvm"
  if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
  fi
  # shellcheck source=/dev/null
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  sanitize_npmrc_for_nvm
  nvm install --lts
  nvm use --lts
  nvm alias default node
}

install_node_linux() {
  log "Installing Node.js via nvm..."
  export NVM_DIR="$HOME/.nvm"
  if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
  fi
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
  sanitize_npmrc_for_nvm
  nvm install --lts
  nvm use --lts
  nvm alias default node
}

# Look for a suitable Node.js on the *plain* PATH first, before touching nvm
# at all. This used to source ~/.nvm/nvm.sh unconditionally up front, which
# on a machine with nvm installed but no default alias/version "in use" yet
# can leave `node` resolving to nothing (or an old shell default) even though
# a perfectly good Node.js is already installed and reachable — tripping the
# "too old" branch and dragging in nvm's install/upgrade path (and its
# prefix/globalconfig error) for a machine that didn't need any of it.
node_major_version() {
  local ver
  ver="$(node --version 2>/dev/null)" || { echo 0; return; }
  local major="${ver#v}"
  major="${major%%.*}"
  echo "${major:-0}"
}

NODE_READY=false
if command -v node &>/dev/null; then
  MAJOR="$(node_major_version)"
  if [ "$MAJOR" -ge 20 ]; then
    ok "Node.js $(node --version) already installed — skipping Node setup"
    NODE_READY=true
  else
    warn "Node.js $(node --version 2>/dev/null || echo '(unknown)') is too old (need ≥20). Upgrading..."
  fi
else
  warn "Node.js not found. Installing..."
fi

if [ "$NODE_READY" = false ]; then
  [[ "$OS" == "Darwin" ]] && install_node_mac || install_node_linux
fi

# Verify
if ! command -v node &>/dev/null; then
  error "Node.js installation failed. Please install it from https://nodejs.org and re-run."
  exit 1
fi
ok "Node.js $(node --version) ready"

# ── 3. Install jivam + jiva-core ─────────────────────────────────────────────
header "Step 2 of 3 — Installing Jivam"
log "Installing jivam and jiva-core globally (this may take a minute)..."
npm install -g jivamai jiva-core
ok "jivam $(jivam --version 2>/dev/null || node -e "const p=require('$(npm root -g)/jivamai/package.json');console.log(p.version)" 2>/dev/null || echo '') installed"
ok "jiva-core installed"

# ── 4. The Jivam app ──────────────────────────────────────────────────────────
# `jivam install` builds the app on this machine: ~/Applications/Jivam.app on a
# Mac (a thin app that uses macOS's own WebKit for its window), an entry in the
# applications menu on Linux (a launcher plus a .desktop file under
# ~/.local/share). Nothing is downloaded that the system would need to trust. It
# also removes the old background service and Safari web app if an earlier
# version left them, and opens Jivam. Same as running it by hand after
# `npm i -g jivamai jiva-core`.

# Linux: the window is drawn by WebKitGTK, which a stock Ubuntu desktop does not
# have, and installing it takes root. Ask (Enter means yes; sudo then asks for the
# password) and run the one command only on a yes.
ensure_linux_window_libs() {
  # Only x86_64 has a native window so far; `jivam install` says so for other CPUs.
  [ "$(uname -m)" = "x86_64" ] || return 0
  if [ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
    warn "No graphical session here (are you on SSH?). Skipping the window libraries; Jivam is still added to your applications menu."
    return 0
  fi

  # Read the list once into a variable: `grep -q` on a pipe ends the writer early, which `pipefail` reports as a failure.
  local known
  known="$({ /sbin/ldconfig -p 2>/dev/null || ldconfig -p 2>/dev/null; } || true)"
  has_lib() { grep -q -- "$1" <<<"$known"; }
  local pkgs=()
  has_lib 'libwebkit2gtk-4.1.so.0' || pkgs+=(libwebkit2gtk-4.1-0)
  has_lib 'libxdo.so.3' || pkgs+=(libxdo3)
  if [ "${#pkgs[@]}" -eq 0 ]; then
    ok "Window libraries already installed"
    return 0
  fi

  warn "Jivam's window needs system libraries that aren't installed yet: ${pkgs[*]}"
  if command -v apt-get &>/dev/null; then
    local cmd="sudo apt-get update && sudo apt-get install -y ${pkgs[*]}"
    local answer="n"
    # stdin is the pipe from curl, so ask on the terminal itself, if there is one. No terminal means nobody
    # to ask, which is a no. Enter is a yes: sudo still asks for the password.
    if { : </dev/tty; } 2>/dev/null; then
      printf "  Run '%s' now? [Y/n] " "$cmd" >/dev/tty
      read -r answer </dev/tty || answer="n"
      [ -z "$answer" ] && answer="y"
    fi
    if [[ "$answer" =~ ^[Yy] ]]; then
      if bash -c "$cmd"; then ok "Window libraries installed"; else warn "That did not finish. Run it yourself: $cmd"; fi
    else
      echo "  To use Jivam's own window, run: $cmd"
      echo "  Until then Jivam opens in your browser."
    fi
  elif command -v dnf &>/dev/null; then
    echo "  Run: sudo dnf install webkit2gtk4.1 libxdo"
  else
    echo "  Install WebKitGTK 4.1 and libxdo with your package manager (they provide libwebkit2gtk-4.1.so.0 and libxdo.so.3)."
  fi
}

header "Step 3 of 3 — Setting up the Jivam app"
if [[ "$OS" == "Linux" ]]; then
  ensure_linux_window_libs
fi
jivam install

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
echo -e "${BOLD}${GREEN}All done!${NC} Jivam is installed."
echo ""
if [[ "$OS" == "Darwin" ]]; then
  echo "  Jivam is open. Next time, launch it from Applications, Spotlight or the Dock (right-click its icon > Options > Keep in Dock)."
else
  echo "  Open Jivam from your applications menu (search for \"Jivam\"), or run jivam in a terminal."
  echo "  Without a desktop session, run jivam serve and open the address it prints."
fi
echo "  Jivam tells you when an update is available."
echo ""
