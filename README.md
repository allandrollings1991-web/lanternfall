# Lanternfall for iPhone and Android

This folder is a complete Capacitor app project for both the App Store and Google Play. The game is `www/index.html`.
Capacitor wraps it in a real iPhone app with native vibration, an icon and a launch screen.
It works fully offline and collects no data.

## What you need

- **Apple Developer account**: $99/year at developer.apple.com/programs. Approval can take a day or two.
- **One way to build:**
  - **No Mac:** a free Codemagic account (codemagic.io) and a free GitHub account.
  - **Mac:** Xcode from the Mac App Store, and Node.js 22 from nodejs.org.

## Step 1: your app id (already set)

The app id is `com.saintvalentine.lanternfall`. It's already in **capacitor.config.json** and **codemagic.yaml**, and it's used for both stores. It can never change once the app is published. Use the same pattern for future games, for example `com.saintvalentine.nextgame`.

## Step 2: create the app in App Store Connect (both routes)

1. developer.apple.com → Certificates, IDs & Profiles → **Identifiers** → **+** → App IDs → App.
   Enter your bundle id and the description "Lanternfall". You don't need to tick any capabilities.
2. appstoreconnect.apple.com → **Apps** → **+** → New App.
   Choose iOS, name Lanternfall, primary language English, your bundle id, and any SKU (for example lanternfall1).
3. Open the app → App Information. Copy the **Apple ID** number.

## Route A: build in the cloud (no Mac)

1. Upload this folder to a new GitHub repository. On github.com: New repository → "uploading an existing file" → drag in everything here.
2. In App Store Connect → Users and Access → **Integrations** → App Store Connect API → **+**.
   Name it Codemagic, give it App Manager access, then download the .p8 key file. You can only download it once.
3. In Codemagic → Team settings → Integrations → **Developer Portal** → Connect.
   Name it exactly `Lanternfall key`. Paste the Issuer ID and Key ID, then upload the .p8 file.
4. In codemagic.yaml, set `APP_STORE_APPLE_ID` to the number from Step 2.3.
5. In Codemagic → Add application → GitHub → your repo → it detects `codemagic.yaml` → **Start new build**.
6. After about 15 minutes the build appears in **TestFlight**. Install the TestFlight app on your iPhone to play it.

Codemagic creates the signing certificate for you through the API key.

## Route B: build on a Mac

```
npm install
npx cap add ios
npx capacitor-assets generate --ios --iconBackgroundColor '#0a0710' --splashBackgroundColor '#07050b'
npm run prep
npx cap sync ios
./scripts/ios-settings.sh
npx cap open ios
```

Then in Xcode:
1. Click App → Signing & Capabilities → pick your Team.
2. Plug in your iPhone and press ▶ to play it on the phone.
3. To upload: Product → Archive → Distribute App → App Store Connect.

## Android: Google Play

You need a **Google Play developer account**: a one-time $25 fee at play.google.com/console. Google verifies your identity, which can take a few days.

1. **Upload the signing key to Codemagic.** Use `lanternfall-upload.jks` from the separate signing zip. Never put it in GitHub.
   Codemagic → Team settings → Code signing identities → **Android keystores** → Upload.
   Use the reference name `lanternfall_upload`, and enter the passwords and alias from `KEEP-THIS-PRIVATE.txt`.
2. **Build.** In Codemagic, start the **Lanternfall Android → Google Play** workflow. After about 10 minutes, download the `.aab` file from the build's Artifacts.
3. **Create the app in Play Console.** Create app → name Lanternfall → Game → Free.
4. **First upload by hand.** Go to Testing → **Internal testing** → Create release → upload the `.aab` and save. Add your own Gmail as a tester to play it on your phone.
5. **Fill in the store listing and App content** using the listing doc: privacy policy, ads = no, Data safety = no data collected, target age 13+, and the content rating questionnaire.
6. **New personal accounts must run a closed test first.** That means at least 12 testers opted in for 14 days in a row before you can apply for production. Friends with Android phones work: add their Gmail addresses to a **Closed testing** track.
7. **Optional: automatic uploads.** In Google Cloud, create a service account with access to your Play Console app, and download its JSON key.
   In Codemagic → Environment variables, make a group `google_play` with a secure variable `GCLOUD_SERVICE_ACCOUNT_CREDENTIALS` set to the JSON contents.
   Then remove the `#` in front of the `groups` and `publishing` lines of the android workflow in codemagic.yaml.

Each Codemagic build gets a higher version number automatically, which Google requires for every upload.

On Android, the back button closes menus, pauses a run, or exits from the title screen.

## Your name in Credits

Open `www/index.html`, search for `const MAKER = '';` and put your name between the quotes, for example `const MAKER = 'Sam Rivera';`. Credits then shows "Made by Sam Rivera".

## Updating the game later

Replace `www/index.html` with the new version, then run the Codemagic workflows again (iOS and Android).

## Before you submit for review

- Privacy policy URL: both stores require one. Edit the email in `docs/privacy.html`, then turn on GitHub Pages (Settings → Pages → main branch, /docs folder). Your URL becomes https://YOUR-NAME.github.io/YOUR-REPO/privacy.html.
- Screenshots, feature graphic and icons: ready-made in the store-graphics zip.
- Age rating questionnaire: fantasy violence, infrequent/mild.
- App Privacy: "Data Not Collected".
