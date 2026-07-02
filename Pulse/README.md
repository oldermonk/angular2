# Pulse — iPhone App

**Pulse** is a native SwiftUI task manager you can build and run on your iPhone.

## What it does

- Add, complete, and delete tasks
- Swipe left on a task to delete it
- Tasks are saved locally on your device
- Time-based greeting (Good morning / afternoon / evening)

## Requirements

| Tool | Version |
|------|---------|
| Mac with macOS | Ventura 13+ (Sonoma recommended) |
| Xcode | 15.0 or later |
| iPhone | iOS 17.0 or later |
| Apple ID | Free account works for personal device testing |

> **Note:** iOS apps must be built on a Mac with Xcode. This repo contains the full source project — clone it on your Mac to run it on your iPhone.

## Run on your iPhone

### 1. Clone and open the project

```bash
git clone <your-repo-url>
cd Pulse
open Pulse.xcodeproj
```

### 2. Set your development team

1. In Xcode, select the **Pulse** project in the left sidebar.
2. Select the **Pulse** target.
3. Open the **Signing & Capabilities** tab.
4. Check **Automatically manage signing**.
5. Choose your **Team** (your personal Apple ID).

If you don't have a team yet: Xcode → Settings → Accounts → add your Apple ID.

### 3. Connect your iPhone

1. Plug your iPhone into your Mac with a USB cable (or use wireless debugging).
2. Unlock your iPhone and tap **Trust** if prompted.
3. In Xcode's device menu (top toolbar), select your iPhone.

### 4. Build and run

Press **⌘R** or click the **Run** button. Xcode installs Pulse on your iPhone.

**First launch on device:** If you see "Untrusted Developer", go to **Settings → General → VPN & Device Management** on your iPhone and trust your developer certificate.

## Project structure

```
Pulse/
├── Pulse.xcodeproj/     # Open this in Xcode
└── Pulse/
    ├── PulseApp.swift   # App entry point
    ├── Models/
    │   ├── TaskItem.swift
    │   └── TaskStore.swift
    ├── Views/
    │   ├── ContentView.swift
    │   └── TaskRow.swift
    └── Assets.xcassets/
```

## Simulator (optional)

If you don't have your iPhone handy, pick any **iPhone simulator** from the device menu in Xcode and press **⌘R**.

## Customize

- **App name:** Change `INFOPLIST_KEY_CFBundleDisplayName` in the target build settings, or rename the target in Xcode.
- **Bundle ID:** Update `PRODUCT_BUNDLE_IDENTIFIER` (default: `com.pulse.tasks`) to something unique under your Apple ID.
- **App icon:** Drag a 1024×1024 PNG into `Assets.xcassets → AppIcon`.

## License

See [LICENSE](LICENSE) in the repository root.
