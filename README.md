# webview-provider — Google WebView for the ZTE F50

The stock ZTE F50 ships **no usable Android System WebView provider**. Any app
that embeds a web view (and many that depend on `Android System WebView`)
crashes or renders a blank screen. This module fixes that.

## What it does

- Installs **Google WebView** (`WebViewGoogle.apk`) as a system app
  (`/system/app/WebViewGoogle/`, systemless via Magisk — no real `/system`
  writes).
- Ships a **product overlay** (`WebViewConfigOverlay.apk`) that registers
  Google WebView as a valid/selectable **system WebView provider**.
- `post-fs-data.sh` re-asserts the APK's permissions + `apk_data_file` SELinux
  context on every boot.

## Install

```sh
# From the bot:
/install_module webview-provider
# or Magisk Manager → Install from storage → webview-provider-vX.Y.Z.zip
```

Reboot, then check **Settings → Apps → Android System WebView** (or developer
options → WebView implementation) — Google WebView should be available/selected.

## Note on size

The module is **~247 MB** because it bundles the full Google WebView APK. This
is a stock Google component, not a custom F50 tool — if you'd rather not pull
247 MB, you can instead sideload Android System WebView from APKMirror/Play and
skip this module. It exists so the WebView fix is reproducible/auto-updating
alongside the other F50 modules.

## Building from source

The 247 MB `WebViewGoogle.apk` exceeds GitHub's 100 MB git-file limit, so it is
**not** committed to this repo — it ships only inside the release `.zip` asset.
To build the installable module, download `WebViewGoogle.apk` from the release
zip (or supply your own Google WebView APK) into
`system/app/WebViewGoogle/WebViewGoogle.apk`, then zip the module directory.

## Uninstall

Remove from Magisk Manager and reboot — the systemless overlay is unmounted and
the device reverts to its stock (WebView-less) state. Nothing is left in `/data`.
