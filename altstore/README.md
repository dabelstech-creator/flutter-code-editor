# Installing the Flutter Code Editor example via AltStore

## AltStore source (hosted on GitHub Pages)

- Source URL: `https://dabelstech-creator.github.io/flutter-code-editor/apps.json`
- Install page: `https://dabelstech-creator.github.io/flutter-code-editor/`
- Bundle identifier: `com.dabelstech.fluttercodeeditor`

## On your iPhone / iPad

1. Install **AltStore Classic** using **AltServer** for Windows or macOS with your Apple ID (https://altstore.io).
2. In AltStore, go to **Sources → +** and add the source URL above (or open the install page on your iPhone and tap **Add Source to AltStore**).
3. Select **Code Editor → Install** and sign in with your Apple ID when AltStore re-signs the IPA.
4. With a free Apple ID, the signing certificate expires every 7 days. Keep AltServer reachable on the same Wi-Fi and use **Refresh All** in AltStore before expiry.

## Building a new IPA

### GitHub Actions (recommended, macOS runner)

Run the **Build AltStore IPA and publish source** workflow from the Actions tab (or `gh workflow run altstore.yml`). It:
- builds the example with `flutter build ios --release --no-codesign`,
- packages `Runner.app` into `flutter-code-editor.ipa`,
- publishes the IPA on the `altstore` GitHub release,
- computes size and SHA-256 and commits the updated `docs/apps.json` used by GitHub Pages.

### Local macOS

```bash
bash altstore/build.sh 1.0.0 1
```

Requires Xcode and Flutter. For a normal development build with your own team, use `example/ios/AltStore-ExportOptions.plist` with `flutter build ipa --release --export-options-plist=example/ios/AltStore-ExportOptions.plist`.

## Notes

- The IPA is intentionally unsigned so AltStore (or SideStore) can re-sign it with your own provisioning profile.
- `com.example.example` was replaced with `com.dabelstech.fluttercodeeditor` to avoid bundle ID collisions with other sideloaded apps.
- No restricted entitlements (iCloud, Push, App Groups, Associated Domains) are used, so free Apple ID signing works.
