import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// A horizontally scrolling list of date items.
///
/// {@tool snippet}
/// This is a sample of a [HorizontalDatePicker] widget.
/// It supports you can create a DatePicker with flexible count of items from [begin] to [end] by [itemCount].
/// By [itemCount] its can split into days, hours, minutes, seconds, that makes you can use this widget in many situations.
///
/// ```dart
///            HorizontalDatePicker(
///                 begin: DateTime.now(),
///                 end: DateTime.now().add(Duration(days: 40)),
///                 selected: DateTime.now(),
///                 onSelected: (item) {
///                 },
///                 itemBuilder: (DateTime itemValue, DateTime? selected) {
///                   var isSelected =
///                       selected?.difference(itemValue).inMilliseconds == 0;
///                   return Text(
///                     itemValue.formatted(pattern: "EEE\ndd/MM\nHH:mm:ss"),
///                     style: TextStyle(
///                       color: isSelected ? Colors.white : Colors.black54,
///                       fontSize: 12,
///                     ),
///                     textAlign: TextAlign.center,
///                   );
///                 },
///                 itemCount: 40,
///                 itemSpacing: 12,
///             )
/// ```
/// {@end-tool}
class HorizontalDatePicker extends StatefulWidget {
  /// The first [DateTime] of the list.
  final DateTime begin;

  /// The [DateTime] that the list ends at.
  final DateTime end;

  /// The currently selected [DateTime], or `null` if nothing is selected.
  final DateTime? selected;

  /// Called when the user presses an item, with the value of that item.
  final void Function(DateTime selected)? onSelected;

  /// The width of a date item.
  final double itemWidth;

  /// The height of a date item, and of the whole widget.
  final double itemHeight;

  /// The spacing between date items.
  final double itemSpacing;

  /// The background color of the selected item.
  final Color selectedColor;

  /// The background color of the unselected items.
  final Color unSelectedColor;

  /// Builds the content of a date item from its value and the current
  /// selection.
  final Widget Function(DateTime itemValue, DateTime? selected) itemBuilder;

  /// The total number of items. It is used to calculate the duration (step)
  /// between two consecutive items.
  final int itemCount;

  /// If true (default), the selected item is scrolled to the center of the
  /// list.
  final bool needFocus;

  /// The curve of the animation used when [needFocus] is true.
  final Curve focusAnimationCurve;

  /// The duration of the animation used when [needFocus] is true.
  final Duration focusAnimationDuration;

  /// Creates a horizontal date picker with [itemCount] items spread evenly
  /// from [begin] to [end].
  const HorizontalDatePicker({
    super.key,
    required this.begin,
    required this.end,
    this.selected,
    this.needFocus = true,
    this.itemHeight = 55,
    this.itemWidth = 55,
    this.itemSpacing = 0,
    this.onSelected,
    this.selectedColor = Colors.orangeAccent,
    this.unSelectedColor = Colors.white,
    required this.itemBuilder,
    required this.itemCount,
    this.focusAnimationCurve = Curves.elasticOut,
    this.focusAnimationDuration = const Duration(milliseconds: 200),
  });

  @override
  State<HorizontalDatePicker> createState() => _HorizontalDatePickerState();
}

class _HorizontalDatePickerState extends State<HorizontalDatePicker> {
  final _scrollController = ScrollController();
  late Duration _step;

  @override
  void initState() {
    super.initState();
    _updateStep();
    _focusSelected(_getSelectedIndex());
  }

  void _updateStep() {
    _step = Duration(
        milliseconds: widget.end.difference(widget.begin).inMilliseconds ~/
            widget.itemCount);
  }

  @override
  void didUpdateWidget(HorizontalDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateStep();

    if (oldWidget.selected != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        if (mounted) _focusSelected(_getSelectedIndex());
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.itemHeight,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final itemValue = widget.begin.add(_step * index);
          final bool isSelected =
              widget.selected != null && _getSelectedIndex() == index;
          return FittedBox(
            child: Container(
              width: widget.itemWidth,
              height: widget.itemHeight,
              margin: EdgeInsets.only(
                left: index == 0 ? widget.itemSpacing : 0,
                right: widget.itemSpacing,
              ),
              color: isSelected ? widget.selectedColor : widget.unSelectedColor,
              child: ElevatedButton(
                onPressed: () {
                  widget.onSelected?.call(itemValue);
                },
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<OutlinedBorder>(
                      const RoundedRectangleBorder()),
                  padding:
                      WidgetStateProperty.all<EdgeInsets>(EdgeInsets.zero),
                  elevation: WidgetStateProperty.all<double>(0.0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor:
                      WidgetStateProperty.all<Color>(Colors.transparent),
                  overlayColor:
                      WidgetStateProperty.all<Color>(widget.selectedColor),
                  minimumSize: WidgetStateProperty.all<Size>(Size.zero),
                ),
                child: widget.itemBuilder(itemValue, widget.selected),
              ),
            ),
          );
        },
        itemCount: widget.itemCount,
      ),
    );
  }

  int _getSelectedIndex() {
    final selected = widget.selected;
    if (selected == null) return -1;
    return (selected.difference(widget.begin).inMilliseconds /
            _step.inMilliseconds)
        .round();
  }

  void _focusSelected(int index) {
    if (!mounted || !widget.needFocus) return;
    if (index < 0 || index >= widget.itemCount) return;
    if (_scrollController.hasClients) {
      final itemSpacing = widget.itemSpacing;
      final itemW = widget.itemWidth;
      final parentW = (context.findRenderObject() as RenderBox).size.width;
      final double a = (parentW - itemW) * 0.5;
      final double b = (itemW + itemSpacing) * index + itemSpacing;
      double offset = b - a;

      offset = offset
          .clamp(0.0, _scrollController.position.maxScrollExtent)
          .toDouble();
      _scrollController.animateTo(offset,
          duration: widget.focusAnimationDuration,
          curve: widget.focusAnimationCurve);
    } else {
      // Sometimes the scroll controller has no client while initializing.
      Future.delayed(const Duration(milliseconds: 200))
          .then((value) => _focusSelected(index));
    }
  }
}

/// A [DateTime] extension used by [HorizontalDatePicker].
extension HorizontalDatePickerDateTimeEx on DateTime {
  /// Converts to a date at 00:00:00.
  DateTime get to000000 => DateTime(year, month, day);

  /// Formats this date, in local time, with [pattern].
  ///
  /// Returns an empty string if [pattern] cannot be applied.
  String formatted({String pattern = 'dd/MM'}) {
    try {
      final f = DateFormat(pattern);
      return f.format(toLocal());
    } catch (e) {
      debugPrint('HorizontalDatePickerDateTimeEx.formatted: $e');
      return '';
    }
  }
}
