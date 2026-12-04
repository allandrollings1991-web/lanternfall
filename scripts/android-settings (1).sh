#!/bin/sh
# Portrait only, release signing from Codemagic's keystore, and the version number.
set -e
M=android/app/src/main/AndroidManifest.xml
G=android/app/build.gradle
grep -q 'screenOrientation' $M || sed -i.bak 's/<activity/<activity android:screenOrientation="portrait"/' $M
VC=${BUILD_NUMBER:-1}
sed -i.bak "s/versionCode [0-9]*/versionCode $VC/" $G
sed -i.bak 's/versionName "[^"]*"/versionName "1.0.0"/' $G
cat >> $G <<'GRADLE'

// Release signing: Codemagic fills these in from the keystore you uploaded.
android {
    signingConfigs {
        release {
            if (System.getenv("CM_KEYSTORE_PATH")) {
                storeFile file(System.getenv("CM_KEYSTORE_PATH"))
                storePassword System.getenv("CM_KEYSTORE_PASSWORD")
                keyAlias System.getenv("CM_KEY_ALIAS")
                keyPassword System.getenv("CM_KEY_PASSWORD")
            }
        }
    }
    buildTypes { release { signingConfig signingConfigs.release } }
}
GRADLE
rm -f $M.bak $G.bak
echo "Android settings applied (versionCode $VC)"
