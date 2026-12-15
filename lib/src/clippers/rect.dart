part of '../../title_widget.dart';

typedef RectClipperBuilder = ClipperBuilder<RectClipper, RectClipperOptions>;

/// Title with clipping by rectangle.
class RectClipper extends Clipper<RectClipperOptions> {
  const RectClipper(super.options);

  @override
  Widget make(Widget w, Title title) =>
      RectClipperView(options: options, child: w);
}

class RectClipperOptions extends ClipperOptions {
  const RectClipperOptions({
    super.width,
    super.height,
    super.padding = EdgeInsets.zero,
    super.margin = const EdgeInsets.all(12),
    super.gradient,
    super.opacity = 1.0,
    super.inverse = false,
    this.radius = defaultRadius,
    this.borderRadius = defaultBorderRadius,
  });

  static const defaultRadius = 12.0;

  static const defaultBorderRadius = BorderRadius.only(
    topLeft: Radius.elliptical(defaultRadius * 2, defaultRadius * 3),
    topRight: Radius.circular(defaultRadius * 2),
    bottomRight: Radius.circular(defaultRadius * 3),
    bottomLeft: Radius.elliptical(defaultRadius * 3, defaultRadius * 5),
  );
  final num radius;

  final BorderRadius borderRadius;

  BorderRadius get effectiveBorderRadius => borderRadius == defaultBorderRadius
      ? _scaledDefaultBorderRadius(radius)
      : borderRadius;

  static BorderRadius _scaledDefaultBorderRadius(num radius) {
    final r = radius.toDouble();

    return BorderRadius.only(
      topLeft: Radius.elliptical(r * 2, r * 3),
      topRight: Radius.circular(r * 2),
      bottomRight: Radius.circular(r * 3),
      bottomLeft: Radius.elliptical(r * 3, r * 5),
    );
  }

  BorderRadius get invertedBorderRadius => BorderRadius.only(
    topLeft: effectiveBorderRadius.topRight,
    topRight: effectiveBorderRadius.topLeft,
    bottomRight: effectiveBorderRadius.bottomLeft,
    bottomLeft: effectiveBorderRadius.bottomRight,
  );
}

class RectClipperView extends ClipperView<RectClipperOptions> {
  const RectClipperView({
    super.key,
    RectClipperOptions? options,
    required super.child,
  }) : super(options: options ?? const RectClipperOptions());

  @override
  ClipRectViewState createState() => ClipRectViewState();
}

class ClipRectViewState extends ClipperViewState {
  @override
  RectClipperView get widget => super.widget as RectClipperView;

  @override
  Widget get clipped => ClipRRect(
    borderRadius: widget.o.inverse
        ? widget.o.invertedBorderRadius
        : widget.o.effectiveBorderRadius,
    child: childForClip,
  );
}
