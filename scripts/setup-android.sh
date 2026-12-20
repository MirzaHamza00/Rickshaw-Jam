#!/usr/bin/env bash
# Creates and configures the Android project for Rickshaw Jam.
# Usage: scripts/setup-android.sh <versionCode> <versionName>
set -euo pipefail
VCODE="$1"; VNAME="$2"
npx cap add android
sed -i -E 's/minSdkVersion = [0-9]+/minSdkVersion = 24/; s/compileSdkVersion = [0-9]+/compileSdkVersion = 36/; s/targetSdkVersion = [0-9]+/targetSdkVersion = 36/' android/variables.gradle
echo "android.suppressUnsupportedCompileSdk=36" >> android/gradle.properties
sed -i 's#<activity#<activity android:screenOrientation="portrait"#' android/app/src/main/AndroidManifest.xml
sed -i -E "s/versionCode [0-9]+/versionCode ${VCODE}/; s/versionName \"[^\"]*\"/versionName \"${VNAME}\"/" android/app/build.gradle
npx capacitor-assets generate --android --iconBackgroundColor "#F7A21E" --splashBackgroundColor "#1F283A" --splashBackgroundColorDark "#1F283A"
npx cap sync android
chmod +x android/gradlew
