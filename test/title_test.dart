import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:title_widget/title_widget.dart';

/// Behavioral coverage for the color math — the pure-logic core
/// of the package.
void main() {
  group('ColorExt.brighten', () {
    test('moves channels toward white', () {
      const base = ui.Color(0xFF404040);
      final brighter = base.brighten(50);
      expect(brighter.r, greaterThan(base.r));
      expect(brighter.g, greaterThan(base.g));
      expect(brighter.b, greaterThan(base.b));
    });

    test('preserves alpha', () {
      const base = ui.Color(0x80102030);
      final brighter = base.brighten(20);
      expect(brighter.a, closeTo(base.a, 0.01));
    });

    test('100 percent reaches white channels', () {
      const base = ui.Color(0xFF102030);
      final maxed = base.brighten(100);
      expect((maxed.r * 255).round(), 255);
      expect((maxed.g * 255).round(), 255);
      expect((maxed.b * 255).round(), 255);
    });

    test('0 percent would be identity but is rejected by assert', () {
      const base = ui.Color(0xFF404040);
      expect(() => base.brighten(0), throwsA(isA<AssertionError>()));
    });

    test('white stays white', () {
      const white = ui.Color(0xFFFFFFFF);
      final brighter = white.brighten(50);
      expect((brighter.r * 255).round(), 255);
    });
  });
}
