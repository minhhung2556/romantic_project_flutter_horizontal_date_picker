# Romantic Project - Flutter Horizontal Date Picker

A horizontally scrolling date picker that splits any time range into days, hours, minutes or seconds.

![Demo](./demo.gif)

## Features

- **Any time step:** pick `begin`, `end` and `itemCount`, and the items are spread evenly between them (days, hours, minutes, seconds or anything else).
- **Your own items:** each item is any widget returned by `itemBuilder`.
- **Auto focus:** the selected item is animated to the center of the list.
- **Date helpers:** `DateTime.formatted()` and `DateTime.to000000` extensions, backed by `intl`.

## Usage samples

The [example](https://pub.dev/packages/flutter_horizontal_date_picker/example) shows four pickers (days, hours, minutes, seconds). The samples below cover options that the example does not show.

**Keep the scroll position when the selection changes**

```dart
HorizontalDatePicker(
  begin: DateTime(2026, 1, 1),
  end: DateTime(2026, 2, 1),
  itemCount: 31,
  needFocus: false,
  selected: selected,
  onSelected: (value) => setState(() => selected = value),
  itemBuilder: (value, selected) => Text(value.formatted(pattern: 'dd')),
)
```

**Change the size, spacing and colors**

```dart
HorizontalDatePicker(
  begin: DateTime(2026, 1, 1),
  end: DateTime(2026, 2, 1),
  itemCount: 31,
  itemWidth: 64,
  itemHeight: 72,
  itemSpacing: 8,
  selectedColor: Colors.teal,
  unSelectedColor: Colors.grey.shade200,
  focusAnimationCurve: Curves.easeOut,
  focusAnimationDuration: const Duration(milliseconds: 400),
  selected: selected,
  onSelected: (value) => setState(() => selected = value),
  itemBuilder: (value, selected) => Text(value.formatted(pattern: 'EEE\ndd')),
)
```

## Customization

`HorizontalDatePicker`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `begin` | `DateTime` | required | The first date of the list. |
| `end` | `DateTime` | required | The date the list ends at. |
| `itemCount` | `int` | required | The total number of items. The step between two items is `(end - begin) / itemCount`. |
| `itemBuilder` | `Widget Function(DateTime itemValue, DateTime? selected)` | required | Builds the content of an item. |
| `selected` | `DateTime?` | `null` | The selected date. `null` selects nothing. |
| `onSelected` | `void Function(DateTime selected)?` | `null` | Called with the value of the pressed item. |
| `needFocus` | `bool` | `true` | Scrolls the selected item to the center of the list. |
| `itemWidth` | `double` | `55` | Width of an item. |
| `itemHeight` | `double` | `55` | Height of an item and of the whole widget. |
| `itemSpacing` | `double` | `0` | Spacing between items. |
| `selectedColor` | `Color` | `Colors.orangeAccent` | Background color of the selected item. |
| `unSelectedColor` | `Color` | `Colors.white` | Background color of the other items. |
| `focusAnimationCurve` | `Curve` | `Curves.elasticOut` | Curve of the focus animation. |
| `focusAnimationDuration` | `Duration` | `200 ms` | Duration of the focus animation. |

`DateTime` extensions

| Member | Description |
|---|---|
| `formatted({String pattern = 'dd/MM'})` | Formats the date in local time with an `intl` pattern. Returns an empty string if the pattern is invalid. |
| `to000000` | The same date at 00:00:00. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
