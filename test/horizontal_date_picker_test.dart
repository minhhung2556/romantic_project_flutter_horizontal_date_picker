import 'package:flutter_horizontal_date_picker/flutter_horizontal_date_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _begin = DateTime(2026, 1, 1);
final _end = DateTime(2026, 1, 11);

Widget _app({
  DateTime? selected,
  void Function(DateTime)? onSelected,
  bool needFocus = true,
  int itemCount = 10,
  Color selectedColor = Colors.red,
  Color unSelectedColor = Colors.white,
  double width = 400,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          width: width,
          child: HorizontalDatePicker(
            begin: _begin,
            end: _end,
            selected: selected,
            onSelected: onSelected,
            needFocus: needFocus,
            itemCount: itemCount,
            selectedColor: selectedColor,
            unSelectedColor: unSelectedColor,
            focusAnimationCurve: Curves.linear,
            itemBuilder: (value, selected) =>
                Text(value.formatted(pattern: 'dd')),
          ),
        ),
      ),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

Color? _colorOfItem(WidgetTester tester, String label) {
  final container = tester.widget<Container>(find
      .ancestor(of: find.text(label), matching: find.byType(Container))
      .first);
  return container.color;
}

void main() {
  testWidgets('builds items at an even step from begin to end',
      (tester) async {
    await tester.pumpWidget(_app(needFocus: false, width: 2000));
    await _settle(tester);

    expect(find.byType(ElevatedButton), findsNWidgets(10));
    for (var i = 1; i <= 10; i++) {
      expect(find.text(i.toString().padLeft(2, '0')), findsOneWidget);
    }
  });

  testWidgets('reports the value of the pressed item', (tester) async {
    DateTime? picked;
    await tester.pumpWidget(
        _app(needFocus: false, width: 2000, onSelected: (v) => picked = v));
    await _settle(tester);

    await tester.tap(find.text('04'));
    await tester.pump();

    expect(picked, DateTime(2026, 1, 4));
  });

  testWidgets('does not throw when onSelected is null', (tester) async {
    await tester.pumpWidget(_app(needFocus: false, width: 2000));
    await _settle(tester);

    await tester.tap(find.text('02'));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('highlights only the selected item', (tester) async {
    await tester.pumpWidget(_app(
      selected: DateTime(2026, 1, 3),
      needFocus: false,
      width: 2000,
    ));
    await _settle(tester);

    expect(_colorOfItem(tester, '03'), Colors.red);
    expect(_colorOfItem(tester, '02'), Colors.white);
    expect(_colorOfItem(tester, '04'), Colors.white);
  });

  testWidgets('highlights nothing when selected is null', (tester) async {
    await tester.pumpWidget(_app(needFocus: false, width: 2000));
    await _settle(tester);

    for (var i = 1; i <= 10; i++) {
      expect(_colorOfItem(tester, i.toString().padLeft(2, '0')), Colors.white);
    }
  });

  testWidgets('scrolls the selected item into view when needFocus is true',
      (tester) async {
    await tester.pumpWidget(_app(selected: DateTime(2026, 1, 10), width: 200));
    await _settle(tester);

    final position = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    expect(position.pixels, greaterThan(0));
  });

  testWidgets('keeps the scroll offset when needFocus is false',
      (tester) async {
    await tester.pumpWidget(
        _app(selected: DateTime(2026, 1, 10), needFocus: false, width: 200));
    await _settle(tester);

    final position = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    expect(position.pixels, 0);
  });

  testWidgets('moves the highlight and scrolls when selected changes',
      (tester) async {
    await tester.pumpWidget(_app(selected: DateTime(2026, 1, 1), width: 200));
    await _settle(tester);
    final before = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position
        .pixels;

    await tester.pumpWidget(_app(selected: DateTime(2026, 1, 10), width: 200));
    await _settle(tester);
    final after = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position
        .pixels;

    expect(after, greaterThan(before));
  });

  testWidgets('can be disposed before the first focus attempt completes',
      (tester) async {
    await tester.pumpWidget(_app(selected: DateTime(2026, 1, 5)));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.takeException(), isNull);
  });
}
