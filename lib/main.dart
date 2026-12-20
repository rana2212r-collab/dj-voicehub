# DJ VOICEHUB — mobile build starter

This project is prepared for building an Android APK using GitHub Actions from an Android phone.

## Build the first demo APK using only your phone

1. Download and extract this ZIP on your Android phone.
2. In a browser, sign in to GitHub and create a **new public or private repository** named `dj-voicehub`.
3. Upload the project files and folders from this extracted folder to the repository root. Make sure `.github/workflows/build-apk.yml` is included. GitHub's website may hide dot-folders in some upload flows; if so, create `.github/workflows` and add `build-apk.yml` using GitHub's web editor.
4. Open the repository's **Actions** tab.
5. Select **Build DJ VOICEHUB APK**. If prompted, enable workflows. Tap **Run workflow**.
6. Wait for the run to finish successfully.
7. Open the completed run, scroll to **Artifacts**, and download `DJ-VOICEHUB-APK`.
8. Extract the artifact ZIP and install `app-release.apk`. Android may ask you to allow installation from that browser/files app.

## Important
- This produces a **UI demo APK**, not a working voice-chat service yet.
- Live group audio and private calls need a signaling backend and WebRTC/SFU infrastructure. Firebase free quotas and any media-server bandwidth limits apply.
- Never put Firebase Admin keys, TURN credentials, or other server secrets in a public repository or inside the APK.
- GitHub Actions usage is subject to GitHub plan limits and may require account verification or billing setup depending on account and repository settings.
