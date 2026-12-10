## 1.0.1

- `ToastMessageBarHelper.createLoading` no longer requires `linearProgressIndicator`.
  It was never used, so it is now optional and deprecated, and will be removed in 2.0.0.
  The bar draws its own indicator from `progressIndicatorController`.
- Added tests for theming, action buttons and `createLoading`.

## 1.0.0

- Works with current Flutter and Dart 3 (Flutter 3.22+).
- `ToastMessageBarHelper` is now exported from the main library import.
- Fixed `routeColor` having no effect when `routeBlur` was not set.
- Fixed a crash when `barBlur` was used without `borderRadius`.
- Fixed `dismiss()` throwing when no result was passed.
- The bar no longer disposes a `progressIndicatorController` it does not own.
- Replaced the deprecated `willPop` with `popDisposition`.
- `onStatusChanged` is now a final field.
- Removed the unused `font_awesome_flutter` dependency.
- New example app, tests, screenshots and documentation.
- Relicensed under MIT and credited another_flushbar, which this package is based on.

## 0.0.8

- Fixed known issues.

## 0.0.7

- Renamed the package to `flutter_toast_message_bar`.

## 0.0.1 – 0.0.6

- Initial releases as `toast_message_bar`.
