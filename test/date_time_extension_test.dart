import 'package:flutter_horizontal_date_picker/flutter_horizontal_date_picker.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('to000000', () {
    test('drops the time of day', () {
      final value = DateTime(2026, 12, 10, 21, 32, 45, 123);
      expect(value.to000000, DateTime(2026, 12, 10));
    });

    test('keeps a date at midnight unchanged', () {
      final value = DateTime(2026, 1, 1);
      expect(value.to000000, value);
    });
  });

  group('formatted', () {
    test('uses dd/MM by default', () {
      expect(DateTime(2026, 3, 7, 9, 5).formatted(), '07/03');
    });

    test('applies a custom pattern', () {
      final value = DateTime(2026, 12, 10, 21, 32, 45);
      expect(value.formatted(pattern: 'yyyy-MM-dd HH:mm:ss'),
          '2026-12-10 21:32:45');
    });

    test('formats the weekday name', () {
      // 2026-12-10 is a Thursday.
      expect(DateTime(2026, 12, 10).formatted(pattern: 'EEE'), 'Thu');
    });

    test('converts UTC values to local time before formatting', () {
      final utc = DateTime.utc(2026, 12, 10, 12);
      expect(utc.formatted(pattern: 'yyyy-MM-dd HH:mm'),
          _expectedLocal(utc, 'yyyy-MM-dd HH:mm'));
    });

    test('returns an empty string for an invalid pattern', () {
      expect(DateTime(2026, 12, 10).formatted(pattern: "'unterminated"), '');
    });
  });
}

String _expectedLocal(DateTime utc, String pattern) {
  final l = utc.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${l.year}-${two(l.month)}-${two(l.day)} ${two(l.hour)}:${two(l.minute)}';
}
