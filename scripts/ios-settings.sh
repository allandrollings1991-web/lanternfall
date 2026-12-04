#!/bin/sh
# Portrait only, no export-compliance question, full-screen look.
P=ios/App/App/Info.plist
B=/usr/libexec/PlistBuddy
$B -c "Add :ITSAppUsesNonExemptEncryption bool false" $P 2>/dev/null || $B -c "Set :ITSAppUsesNonExemptEncryption false" $P
$B -c "Delete :UISupportedInterfaceOrientations" $P 2>/dev/null
$B -c "Add :UISupportedInterfaceOrientations array" $P
$B -c "Add :UISupportedInterfaceOrientations:0 string UIInterfaceOrientationPortrait" $P
$B -c "Delete :UISupportedInterfaceOrientations~ipad" $P 2>/dev/null
$B -c "Add :UISupportedInterfaceOrientations~ipad array" $P
$B -c "Add :UISupportedInterfaceOrientations~ipad:0 string UIInterfaceOrientationPortrait" $P
$B -c "Add :UIRequiresFullScreen bool true" $P 2>/dev/null || true
$B -c "Add :UIStatusBarHidden bool true" $P 2>/dev/null || $B -c "Set :UIStatusBarHidden true" $P
$B -c "Add :UIViewControllerBasedStatusBarAppearance bool false" $P 2>/dev/null || $B -c "Set :UIViewControllerBasedStatusBarAppearance false" $P
# iPhone only (no iPad screenshots needed)
sed -i '' 's/TARGETED_DEVICE_FAMILY = "1,2";/TARGETED_DEVICE_FAMILY = 1;/g' ios/App/App.xcodeproj/project.pbxproj
echo "Info.plist updated"
