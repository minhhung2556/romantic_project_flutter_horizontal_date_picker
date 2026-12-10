## [2.0.0] - 10/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
  * The type of `HorizontalDatePicker.onSelected` is now `void Function(DateTime selected)?` (it was `Function(DateTime selected)?`).
* **Dependencies**:
  * Upgraded `intl` from `^0.17.0` to `^0.20.2`.
* **Improvements**:
  * Replaced the deprecated `MaterialStateProperty` with `WidgetStateProperty`.
  * Documented every public member.
  * Stopped the focus retry loop and ignored late callbacks after the widget is disposed.
  * Removed debug logging.
  * Verified with Flutter 3.50.1 (Dart 3.14.0). `flutter analyze` reports no issues.
* **Tests**:
  * Added unit tests for the `DateTime` extensions and widget tests for `HorizontalDatePicker`.
* **Example**:
  * Migrated to `material_ui` and simplified the example app.
  * Aligned the bundle id to `com.romanticdeveloper.example` on Android and iOS.
  * Upgraded the Android project (Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20) to build with Flutter 3.50.1.
  * Refreshed `demo.gif`.

## [1.1.0] - 25/05/2022

* Migrate to flutter 3.0.1.

## [1.0.1] - 23/07/2021

* Focus selected item on initState.

## [1.0.0+1] - 25/06/2021

* Fix demo gif.

## [1.0.0] - 28/05/2021

* First release version.