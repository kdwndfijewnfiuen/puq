# YWPMod — UI / native bridge scaffold

The HTML resource is now UI-only. It contains no offset table, patch bytes, h5gg, or h5frida calls.

## Structure

- `Resources/index.html`: original menu appearance with UI-only toggle handlers
- `Sources/Menu.mm`: WKWebView host
- `Sources/Bridge.mm`: JavaScript-to-native message bridge
- `Sources/Features.mm`: native feature-state registry
- `Sources/Settings.mm`: settings persistence
- `Sources/Offsets.mm`: native-side offset/configuration module placeholder (no concrete addresses)
- `Sources/Core.mm`, `Sources/Tweak.xm`: tweak lifecycle / entry point

## Bridge format

A toggle sends a message such as:

```javascript
window.webkit.messageHandlers.ywp.postMessage({
  action: "setFeature",
  feature: "changeSpeed",
  enabled: true
});
```

The current native implementation records feature state only. It does not apply runtime memory modifications.

## Build

Requires Theos and an iOS SDK:

```sh
make package
```
