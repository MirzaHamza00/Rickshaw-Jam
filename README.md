# Rickshaw Jam, by Imaginary Works

A traffic puzzle game for Android: tap rickshaws to clear jammed Pakistani city roads, and clear the gold route for the ambulance.

- Package: `com.imaginaryworks.rickshawjam`
- The game is `www/index.html` (three.js is bundled in `www/lib`, so it works offline)
- Privacy policy: [PRIVACY.md](PRIVACY.md)

## Test builds (APK)

Every push to `main` builds a test APK (with Google test ads) under **Releases**.

## Play Store release (AAB)

1. Add the signing secrets once: Settings > Secrets and variables > Actions > New repository secret:
   `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`.
2. Actions > **Build Play Store release (AAB)** > Run workflow, and enter the version (for example `1.0.0`).
3. The signed `.aab` (real ads) is attached to a private draft release. Upload it in Play Console.
