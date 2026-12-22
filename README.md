# SG Gaming — Standalone Android WebView App

Native Android WebView wrapper for `https://samarth-51.gt.tc/index.html` (`com.sggaming.app`).

## Included Requirements

- **Standalone WebView** — Does not launch Chrome or Custom Tabs. All `samarth-51.gt.tc` pages stay inside the app window.
- **No pull-to-refresh** — No `SwipeRefreshLayout` dependency, `overScrollMode="never"`, and document-level `overscroll-behavior: none` CSS guard.
- **Mobile-only layout** — Locked to portrait orientation with viewport scaling, JavaScript, `localStorage` (DOM storage), cookies, and autoplay media enabled.
- **App identity & navigation** — Named **SG Gaming** (`com.sggaming.app`), dark status bar (`#08090b`), and back button navigates WebView history before closing.
- **File uploads & external links** — Supports `<input type="file">` (including `map.php` image thumbnail uploads) and opens YouTube, WhatsApp, Telegram, Instagram, `tel:`, `mailto:`, and third-party domains outside the WebView.

## Option 1: Build Signed `sg.apk` in the Cloud (No Android Studio Needed)

1. Unzip this project and upload the folder contents to a new GitHub repository (public or private).
2. Open the **Actions** tab in GitHub.
3. Select **Build Signed sg.apk** and click **Run workflow** (it also runs automatically on push to `main`).
4. Wait ~2 minutes, open the finished run, and download **sg-android-apk** containing your signed, ready-to-install **`sg.apk`**.

## Option 2: Build Locally with Android Studio or Gradle CLI

- Open this folder in **Android Studio** → **Build** → **Generate Signed App Bundle / APK** → **APK** → choose **release**, or run `./build-sg-apk.sh` on macOS/Linux with JDK 17 and Android SDK 35 installed.
- Output path: `app/build/outputs/apk/release/sg.apk`.
