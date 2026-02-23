#!/usr/bin/env bash
set -euo pipefail

# Builds a signed .ipa for physical iPhone install (Ad Hoc distribution).
# Requirements (run on macOS):
# 1) Xcode + command line tools
# 2) xcodegen (brew install xcodegen)
# 3) Apple signing cert/profile configured in Xcode

SCHEME="EVTracker"
CONFIGURATION="Release"
ARCHIVE_PATH="build/${SCHEME}.xcarchive"
EXPORT_PATH="build/export"
EXPORT_OPTIONS_PLIST="ios/ExportOptions-AdHoc.plist"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "xcodegen is required. Install with: brew install xcodegen"
  exit 1
fi

if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "xcodebuild is required. Install Xcode command line tools first."
  exit 1
fi

echo "Generating Xcode project from project.yml ..."
xcodegen generate

echo "Archiving app ..."
xcodebuild \
  -project EVTracker.xcodeproj \
  -scheme "$SCHEME" \
  -configuration "$CONFIGURATION" \
  -destination 'generic/platform=iOS' \
  -archivePath "$ARCHIVE_PATH" \
  archive

echo "Exporting IPA ..."
xcodebuild \
  -exportArchive \
  -archivePath "$ARCHIVE_PATH" \
  -exportPath "$EXPORT_PATH" \
  -exportOptionsPlist "$EXPORT_OPTIONS_PLIST"

echo "Done. IPA available at: $EXPORT_PATH/$SCHEME.ipa"
