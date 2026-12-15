part of '../../title_widget.dart';

extension ColorExt on ui.Color {
  /// Make the color brighter.
  ui.Color brighten([int percent = 12]) {
    if (percent < 1 || percent > 100) {
      throw ArgumentError.value(
        percent,
        'percent',
        'Percentage must be between 1 and 100.',
      );
    }

    final p = percent / 100;

    final alpha255 = (a * 255.0).round().clamp(0, 255);
    final red255 = (r * 255.0).round().clamp(0, 255);
    final green255 = (g * 255.0).round().clamp(0, 255);
    final blue255 = (b * 255.0).round().clamp(0, 255);

    return ui.Color.fromARGB(
      alpha255,
      red255 + ((255 - red255) * p).round(),
      green255 + ((255 - green255) * p).round(),
      blue255 + ((255 - blue255) * p).round(),
    );
  }
}
