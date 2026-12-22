#!/usr/bin/env bash
set -euo pipefail

KEYSTORE="release-keystore.jks"
ALIAS="sggaming"

if [ ! -f "$KEYSTORE" ]; then
  echo "Creating release keystore: $KEYSTORE"
  read -rsp "Enter new keystore password (min 6 chars): " PASS
  echo
  keytool -genkeypair -v \
    -keystore "$KEYSTORE" \
    -alias "$ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$PASS" -keypass "$PASS" \
    -dname "CN=SG Gaming, O=com.sggaming.app, C=IN"
  export SIGNING_STORE_FILE="$(pwd)/$KEYSTORE"
  export KEYSTORE_PASSWORD="$PASS"
  export KEY_ALIAS="$ALIAS"
  export KEY_PASSWORD="$PASS"
fi

if [ -f "./gradlew" ]; then
  ./gradlew assembleRelease
else
  gradle assembleRelease
fi

echo ""
echo "Signed APK ready at: app/build/outputs/apk/release/sg.apk"
