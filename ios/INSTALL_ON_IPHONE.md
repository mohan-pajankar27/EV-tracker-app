# Install EVTracker on a Physical iPhone

This repository now includes an IPA build pipeline so you can generate an installable iOS app package.

## 1) Prepare signing

1. Open **Xcode** on macOS.
2. Sign in with your Apple ID (Xcode → Settings → Accounts).
3. Ensure your target bundle ID in `project.yml` is unique for your account.
4. Update `ios/ExportOptions-AdHoc.plist` (`teamID`) with your Apple team ID.

## 2) Build an installable IPA

```bash
./scripts/build_ipa.sh
```

Output:

- `build/export/EVTracker.ipa` (installable package for registered devices)

## 3) Install on iPhone

### Option A — Apple Configurator (recommended)

1. Install Apple Configurator from the Mac App Store.
2. Connect iPhone via USB.
3. Drag `build/export/EVTracker.ipa` into your device in Configurator.

### Option B — Xcode Devices window

1. Open Xcode.
2. Window → Devices and Simulators.
3. Select your iPhone.
4. Use **+** under Installed Apps and select `build/export/EVTracker.ipa`.

## Troubleshooting

- **Signing/profile errors:** confirm your device UDID is in the provisioning profile.
- **Untrusted developer on phone:** Settings → General → VPN & Device Management → Trust developer profile.
- **Build fails with missing xcodegen:** `brew install xcodegen`.
