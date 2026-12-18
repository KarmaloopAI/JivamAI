---
layout: page
title: "Krutrim Cloud desktop app: Jivam"
description: "Jivam is a free Krutrim Cloud desktop app for macOS, Windows and Ubuntu. Paste your Krutrim Cloud API key, pick a model, and chat. One command to install."
permalink: /krutrim-cloud-desktop-app/
---

# Krutrim Cloud desktop app: Jivam

Jivam is a free desktop app for Krutrim Cloud. Install it on macOS, Windows or Ubuntu with
one command, paste a Krutrim Cloud API key, and the full app is free: no subscription, no
message limits, no credit card. Your key stays on your computer and your API calls go
straight from Jivam to Krutrim Cloud.

Krutrim Cloud is Ola's AI cloud platform. A desktop client that takes a Krutrim Cloud key
puts its models in a native app on your computer, not a browser tab. Jivam is that client,
and it is built in India: it understands 22 Indian languages, and
Krutrim Cloud sits alongside Sarvam AI as a one-click provider preset.

## What is the Krutrim Cloud desktop app from Jivam?

Jivam is a desktop AI chat app that runs on your own Krutrim Cloud API key. You create the
key in the Krutrim Cloud console, paste it into Jivam's provider setup, and Jivam calls
Krutrim Cloud directly from your computer. There is no Jivam server in between, and the app
itself costs nothing to download and use.

## What you get

- **Conversation mode** for multi-turn chat with web access.
- **Code mode** for writing and debugging code.
- **Cowork mode** for long-horizon tasks, listed as coming soon.
- **22 Indian languages**, including Hindi, Tamil, Bengali, Marathi and Telugu.
- **Model switching** mid-session from the model picker.

## How to set up Jivam with a Krutrim Cloud key

1. Create an API key in the Krutrim Cloud console (cloud.olakrutrim.com).
2. Install Jivam with one command: `curl -fsSL https://jivamai.com/install.sh | bash` on
   macOS or Linux, or `irm https://jivamai.com/install.ps1 | iex` on Windows.
3. Open Jivam's provider setup and choose Krutrim Cloud.
4. Paste your key.
5. Pick a model. The Krutrim Cloud preset defaults to gpt-oss-120b, and vision runs through
   a bundled multimodal model.
6. Chat. Switch models mid-session whenever you want.

## Where your key lives

Your key stays on your computer. Jivam keeps settings, API keys and conversations in
`~/.jivam` on your machine, and your API calls go straight from Jivam to Krutrim Cloud.
Closing the window quits the app; nothing leaves your computer except your model API calls.

## What it costs

The app is free. With your own Krutrim Cloud key, the provider bills you for what you use,
not Jivam. Krutrim Cloud's pricing and free tiers change often enough that you should check
the provider's pricing page before you commit. If you would rather not manage a key at all,
Jivam's managed plans handle API access for you, starting free with 50 messages a day.

## Why a desktop app for Krutrim Cloud?

A browser tab keeps Krutrim Cloud at arm's length. Jivam is a
native desktop app: local file access, drag-in context in Code Mode, keyboard shortcuts, and
background updates through the same npm path it was installed with. It also takes keys from
Sarvam AI, Groq, Together AI and any OpenAI-compatible endpoint, so you are not locked to
one provider. If your key is from Krutrim Cloud, Jivam is the desktop app built for it.

Ready to try it? The [download page](/download/) has the one-line install for macOS, Windows
and Ubuntu, and [AI chat app with your own API key](/own-api-key/) explains how
bring-your-own-key works across every provider Jivam supports.

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "Is there a Krutrim Cloud desktop app?",
      "acceptedAnswer": { "@type": "Answer", "text": "Jivam is a free desktop app that runs on your own Krutrim Cloud API key. Install it on macOS, Windows or Ubuntu with one command, paste a key from the Krutrim Cloud console, and chat. The app is free; Krutrim Cloud bills you for model usage." }
    },
    {
      "@type": "Question",
      "name": "How do I connect Jivam to Krutrim Cloud?",
      "acceptedAnswer": { "@type": "Answer", "text": "Create an API key in the Krutrim Cloud console, install Jivam, open provider setup, choose Krutrim Cloud and paste the key. The preset defaults to gpt-oss-120b, and you can switch models mid-session." }
    },
    {
      "@type": "Question",
      "name": "Does the Jivam Krutrim Cloud app cost anything?",
      "acceptedAnswer": { "@type": "Answer", "text": "The app is free to download and use with your own key. Krutrim Cloud bills you directly for what you use. Jivam also offers managed plans starting free with 50 messages a day if you prefer not to manage a key." }
    }
  ]
}
</script>
