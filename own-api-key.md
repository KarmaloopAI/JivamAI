---
layout: page
title: "AI chat app with your own API key"
description: "Jivam is a free desktop AI chat app that runs on your own API key, including Sarvam AI and Krutrim Cloud. One command to install on macOS, Windows or Ubuntu."
permalink: /own-api-key/
---

# AI chat app with your own API key

Jivam is a free desktop AI chat app that runs on your own API key. Install it on macOS,
Windows or Ubuntu with one command, paste a key from Sarvam AI, Krutrim Cloud, Groq, Together
AI or any OpenAI-compatible endpoint, and the full app is free: no subscription, no message
limits, no credit card. Your key stays on your computer and your API calls go straight from
Jivam to the provider.

Most AI chat apps bill you monthly. A bring-your-own-key app works differently: you get an
API key from a model provider, paste it into the app, and the provider bills you directly for
what you use. Light users often pay less this way, and you are never locked to one provider.

## What is a bring-your-own-key AI app?

A bring-your-own-key (BYOK) AI app is an app that runs its AI on your own provider account
instead of selling you a subscription. The app gives you the chat interface; the provider
gives you the model and the bill. You can swap providers by pasting a different key.

## Which providers can you use with Jivam?

Jivam ships with one-click presets for India's own models, plus the international options
most BYOK apps cover.

| Provider | What you need | Notes |
|---|---|---|
| Sarvam AI | An API key from your Sarvam AI account | One-click setup. Runs Sarvam-105B, India's most capable reasoning model. Jivam respects Sarvam's standard plan caps (4,096 output tokens per completion, 40 requests a minute) automatically. |
| Krutrim Cloud | An API key from the Krutrim Cloud console | Default model is gpt-oss-120b; vision runs through a bundled multimodal model. |
| Groq | An API key from Groq | One-click preset. Groq has a free tier; check its current limits on Groq's own pricing page. |
| Together AI | An API key from Together AI | One-click preset. |
| Any OpenAI-compatible endpoint | A base URL and a key | Paste either the base URL or the full chat-completions URL; Jivam normalizes both. |

Not locked to one provider: switch models mid-session from the model picker, which lists
every model your provider currently offers.

## Where does your API key live?

Your key stays on your computer. Jivam keeps settings, API keys and conversations in
`~/.jivam` on your machine, and your API calls go straight from Jivam to the provider. There
is no Jivam server in between. Closing the window quits the app; it runs only on your
computer, and nothing leaves it except your model API calls.

## What does your key cost to run?

The provider bills you, not Jivam. Sarvam AI gives every verified user Rs 100 worth of free
credits on signup and bills pay as you go after that, with no monthly commitment. Krutrim
Cloud, Groq and Together AI each have their own pricing and free tiers, which change often
enough that you should check the provider's pricing page before you commit.

If you would rather not manage a key at all, Jivam's managed plans handle API access for
you, starting free with 50 messages a day.

## How to set it up

1. Get an API key from your provider (for Sarvam AI: create a key in your Sarvam AI account).
2. Install Jivam with one command: `curl -fsSL https://jivamai.com/install.sh | bash` on
   macOS or Linux, or `irm https://jivamai.com/install.ps1 | iex` on Windows.
3. Open Jivam's provider setup and paste your key.
4. Pick a model from the picker.
5. Chat. Switch models mid-session whenever you want.

## Jivam compared with other BYOK chat apps

| App | Price | Platforms | What stands out |
|---|---|---|---|
| Jivam | Free with your own key | macOS, Windows, Ubuntu | Sarvam AI and Krutrim Cloud presets, 22 Indian languages, built on the open-source Jiva agent engine. |
| Chatbox | Free with your own keys | Windows, Mac, Linux, iOS, Android | Cross-platform with mobile apps. |
| Jan | Free, open source | Windows, Mac, Linux | Runs local models offline on your computer. |
| Msty | Free desktop app | Windows, macOS, Linux | Local models via Ollama plus online models. |
| TypingMind | One-time license from $39 | Browser | No install; runs in the browser. |
| Askimo | Free, open source | macOS, Windows, Linux | Desktop client with local LLM support. |

The honest difference: every app in this table takes your key and keeps the interface out of
your bill. Jivam's edge is India's models. If your key is from Sarvam AI or Krutrim Cloud,
Jivam is the desktop app built for it, with one-click setup and the provider's rate limits
handled for you.

## Questions people ask

**Is a BYOK AI app actually free?**
The app is free; the model usage is not. You pay the provider for what you use, which for
light chat is often less than a monthly subscription. Sarvam AI starts you with Rs 100 of
free credits.

**Where is my API key stored?**
On your computer. Jivam keeps it in `~/.jivam` with your settings and conversations, and
calls the provider directly. Uninstalling the app leaves your keys and conversations in
place until you remove them.

**Can I use a Sarvam AI key in a desktop app?**
Yes. Jivam has one-click Sarvam AI setup: paste your key, pick Sarvam-105B, and Jivam
respects the standard plan's 4,096-token completion cap and 40 requests a minute without you
configuring anything.

Ready to try it? The [download page](/download/) has the one-line install for macOS, Windows
and Ubuntu, and the [pricing page](/pricing/) explains the managed plans if you decide a key
is not for you.

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "Is a BYOK AI app actually free?",
      "acceptedAnswer": { "@type": "Answer", "text": "The app is free; the model usage is not. You pay the provider for what you use, which for light chat is often less than a monthly subscription. Sarvam AI starts you with Rs 100 of free credits." }
    },
    {
      "@type": "Question",
      "name": "Where is my API key stored?",
      "acceptedAnswer": { "@type": "Answer", "text": "On your computer. Jivam keeps it in ~/.jivam with your settings and conversations, and calls the provider directly. Uninstalling the app leaves your keys and conversations in place until you remove them." }
    },
    {
      "@type": "Question",
      "name": "Can I use a Sarvam AI key in a desktop app?",
      "acceptedAnswer": { "@type": "Answer", "text": "Yes. Jivam has one-click Sarvam AI setup: paste your key, pick Sarvam-105B, and Jivam respects the standard plan's 4,096-token completion cap and 40 requests a minute without you configuring anything." }
    }
  ]
}
</script>
