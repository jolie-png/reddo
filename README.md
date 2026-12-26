# Reddo

A mobile-friendly, static prototype for sending coffee, lunch, or dinner to a friend who lives far away. The sender sets a spending limit and adds a personal note; the recipient picks from sample restaurants and chooses when to use the gift. It includes an envelope reveal, a one-tap “Reddo them back” path, and a chat-story companion.

**This is a visual prototype only.** It does not process payments, place food orders, deliver messages, or create redeemable vouchers. User-selected photos stay in the current browser session.

## Run locally

Open `index.html` in a browser, or serve this directory with any static web server. The site has no build step or runtime dependencies; Google Fonts are optional external fonts.

## Publish with GitHub Pages

Before the first deployment, open **Settings → Pages** and set the build and deployment source to **GitHub Actions**. This one-time setup requires repository administration permissions; the workflow only deploys and does not create the Pages site. After Pages is enabled, the included GitHub Actions workflow deploys the repository root whenever a commit is pushed to `main`. After a successful run, the site is available at:

<https://jolie-png.github.io/reddo/>

`chat.html` is the chat-story page and is linked from the main site.