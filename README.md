# Reddo

A mobile-friendly, static “The Table” prototype for sending coffee, lunch, or dinner to a friend who lives far away. It uses illustrated plates on a green checkered tablecloth, a white bottom sheet, subtle selection and lid-reveal motion, and an offline conversation with pink envelopes. The sender adds a personal touch; the recipient can choose a place or general treat and send a gift back.

**This is a visual prototype only.** It does not process payments, place food orders, deliver messages, or create redeemable vouchers. User-selected photos stay in the current browser session.

## Run locally

Open `index.html` in a browser, or serve this directory with any static web server. The site has no build step or runtime dependencies; Google Fonts are optional external fonts.

## Publish with GitHub Pages

Before the first deployment, open **Settings → Pages** and set the build and deployment source to **GitHub Actions**. This one-time setup requires repository administration permissions; the workflow only deploys and does not create the Pages site. After Pages is enabled, the included GitHub Actions workflow deploys the repository root whenever a commit is pushed to `main`. After a successful run, the site is available at:

<https://jolie-png.github.io/reddo/>

`chat.html` is the chat-story page and is linked from the main site.

## Swift Student Challenge foundation

The `SwiftUIFoundation/` folder contains the first native SwiftUI stage:

- `Friend` model and birthday calculation
- `TableclothBackground`
- `FriendPlateView`
- `ReddoHomePreview`
- `ReddoApp`

These files are source guidance for Xcode and are not embedded in the website. This Linux host cannot compile SwiftUI or create an `.xcodeproj`; open the files in Xcode on macOS for previews and device testing.