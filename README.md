<h1 align="center">flutter_toast_message_bar</h1>

<p align="center">
  Animated toast and snackbar messages for Flutter: success, info, error, action, loading and input bars.
</p>

<p align="center">
  <a href="https://pub.dev/packages/flutter_toast_message_bar"><img src="https://img.shields.io/pub/v/flutter_toast_message_bar?color=38BDF8&label=pub.dev" alt="pub version"></a>
  <a href="https://github.com/dineshkumaratti/toast_message_bar/actions/workflows/main.yml"><img src="https://github.com/dineshkumaratti/toast_message_bar/actions/workflows/main.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-6366F1" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/platform-android%20%7C%20ios%20%7C%20web%20%7C%20desktop-0B1120" alt="platforms">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/dineshkumaratti/toast_message_bar/master/doc/screenshots/variants.png" width="560" alt="Success, info, error, action and gradient toast messages">
</p>

## Features

- Ready-made **success, info, error, action and loading** bars through `ToastMessageBarHelper`
- **Top or bottom** placement, floating or grounded style
- **Swipe to dismiss**, auto-hide after a duration, or stay until dismissed
- **Action buttons** that return a result, for example an undo
- **Progress indicator** driven by your own `AnimationController`
- **Input bars** that host a `Form`
- Full styling: colours, gradients, borders, shadows, blur, margins and custom title or message widgets
- Status callbacks for appearing, showing, hiding and dismissed

## Install

```yaml
dependencies:
  flutter_toast_message_bar: ^1.0.1
```

```dart
import 'package:flutter_toast_message_bar/toast_message_bar.dart';
```

## Usage

### One-liners

```dart
ToastMessageBarHelper.createSuccess(
  title: 'Payment received',
  message: 'Your order #4821 is confirmed.',
).show(context);

ToastMessageBarHelper.createInformation(message: 'Restart the app to update.').show(context);

ToastMessageBarHelper.createError(
  title: 'Upload failed',
  message: 'Check your connection and try again.',
).show(context);
```

### Action with a result

```dart
late ToastMessageBar<bool> bar;
bar = ToastMessageBar<bool>(
  message: 'Message archived',
  borderRadius: BorderRadius.circular(12),
  margin: const EdgeInsets.all(12),
  mainButton: TextButton(
    onPressed: () => bar.dismiss(true),
    child: const Text('UNDO'),
  ),
  duration: const Duration(seconds: 4),
);

final undo = await bar.show(context);
if (undo == true) restoreMessage();
```

### Fully custom

```dart
ToastMessageBar(
  title: 'Heads up',
  message: 'Swipe up to dismiss.',
  toastMessageBarPosition: ToastMessageBarPosition.top,
  backgroundGradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF38BDF8)]),
  borderRadius: BorderRadius.circular(12),
  margin: const EdgeInsets.all(12),
  boxShadows: const [BoxShadow(color: Colors.black26, blurRadius: 12)],
  duration: const Duration(seconds: 3),
).show(context);
```

### Loading

```dart
controller.forward(from: 0);
ToastMessageBar(
  title: 'Uploading photos',
  message: '3 of 12 files',
  showProgressIndicator: true,
  progressIndicatorController: controller, // you own and dispose it
).show(context);
```

## Main options

| Option | Default | What it does |
|---|---|---|
| `title` / `titleText` | – | Title string, or any widget |
| `message` / `messageText` | – | Message string, or any widget (one is required unless `userInputForm` is set) |
| `icon`, `shouldIconPulse` | –, `true` | Leading icon and its pulse animation |
| `mainButton` | – | Trailing action widget |
| `duration` | `null` | Auto-hide delay; `null` keeps the bar until dismissed |
| `toastMessageBarPosition` | `bottom` | `top` or `bottom` |
| `toastMessageBarStyle` | `floating` | `floating` or `grounded` |
| `isDismissible`, `toastMessageBarDirection` | `true`, `vertical` | Swipe to dismiss and its direction |
| `backgroundColor`, `backgroundGradient` | `#303030`, – | Bar background |
| `leftBarIndicatorColor` | – | Coloured strip on the leading edge |
| `borderRadius`, `borderColor`, `borderWidth` | – | Shape and border |
| `margin`, `padding`, `maxWidth` | `0`, `16`, – | Layout |
| `barBlur`, `routeBlur`, `routeColor` | `0`, –, – | Blur behind the bar, and blur or tint over the page |
| `blockBackgroundInteraction` | `false` | Block taps on the page while the bar is shown |
| `onTap`, `onStatusChanged` | – | Callbacks |

Run the [example app](example/lib/main.dart) to try every variant.

## Credits

Based on [another_flushbar](https://pub.dev/packages/another_flushbar) by André Haueisen Batista de Lima and Hamid Wakili (MIT).

## License

[MIT](LICENSE)
