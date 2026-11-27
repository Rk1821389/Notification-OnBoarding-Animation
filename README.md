# Notification Permission Onboarding Animation

A SwiftUI iOS sample that shows an animated onboarding screen for asking the user to allow push notifications. A mock iPhone home screen shows a notification sliding in and out on a loop, and a button starts the system permission prompt. The button text and the next step change based on the current authorization status.

Built by following this YouTube tutorial: https://www.youtube.com/watch?v=Cbgvi4G_LIs

## Features

- Animated, looping mock notification above the onboarding copy.
- Requests `alert`, `badge`, and `sound` permissions through `UNUserNotificationCenter`.
- Reads the current authorization status on appear:
  - **Authorized:** the button reads "You're All Set!" and calls the primary action.
  - **Denied:** the button reads "Go to Settings" and opens the app's notification settings.
  - **Not determined:** the primary button requests permission, and a secondary "Ask me Later" button appears.
- Dims the screen and shows a pointer arrow at the Allow button while the system prompt is open.
- Reusable `NotificationOnboarding` view, configured with a `NotificationOnboardingConfig` and a custom logo view.

## Requirements

- Xcode with the iOS 27 SDK (the project's `IPHONEOS_DEPLOYMENT_TARGET` is `27.0`).
- Swift 5.0 language mode.
- A physical device or simulator for testing. Notification permission prompts only appear once per install, so reset the permission by deleting and reinstalling the app to see the first-run flow again.

## Project Structure

```
NotificationPermission/
├── NotificationPermissionApp.swift      # App entry point
├── ContentView.swift                    # Sample configuration and callbacks
├── Helpers/
│   └── NotificationOnboarding.swift     # Reusable onboarding view and animations
└── Assets.xcassets/                     # App icon and accent color
```

## Getting Started

1. Clone the repository and open `NotificationPermission.xcodeproj` in Xcode.
2. Select your development team under **Signing & Capabilities**, and change the bundle identifier if needed.
3. Run the app on a device or simulator.

## Customizing

`ContentView` builds the onboarding screen from a config and three callbacks:

```swift
let config = NotificationOnboardingConfig(
    title: "Stay Connected with\nPush Notifications",
    content: "We will send you push notifications to keep you updated.",
    notificationTitle: "Hello iJustine!",
    notificationContent: "Lorem ipsum is simply dummy text.",
    primaryButtonTitle: "Continue",
    secondaryButtonTitle: "Ask me Later"
)

NotificationOnboarding(config: config) {
    // Your app logo
    Image(systemName: "applelogo")
} onPermissionChange: { isApproved in
    // Called with the result of the permission request
} onPrimaryButtonTap: {
    // Called when permission is already granted and the user taps the button
} onSecondaryButtonTap: {
    // Called when the user taps "Ask me Later"
}
```

Replace the sample copy, the notification text, and the placeholder logo with your app's values. The arrow offset in `NotificationOnboarding.swift` is tuned for the button layout. It uses a different value on iOS 26, so adjust it if your button layout changes.

## Notes

- Notification delivery itself is not implemented. The sample only requests permission and shows a mock notification.
- The `onPrimaryButtonTap` and `onSecondaryButtonTap` callbacks only log to the console in the sample.

## Credits

Based on the tutorial linked above.
