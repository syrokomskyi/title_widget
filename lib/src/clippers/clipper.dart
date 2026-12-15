part of '../../title_widget.dart';

typedef ClipperBuilder<C extends Clipper, O extends ClipperOptions> =
    C Function(O options);

/// Base class for own clipper.
abstract class Clipper<O extends ClipperOptions> {
  const Clipper(this.options);

  final O options;
  O get o => options;

  Widget make(Widget w, Title title);
}

/// Base class for options of clipper.
class ClipperOptions {
  const ClipperOptions({
    this.width,
    this.height,
    this.padding = EdgeInsets.zero,
    this.margin = const EdgeInsets.all(12),
    this.gradient,
    this.opacity = 1.0,
    this.inverse = false,
  }) : assert(
         opacity >= 0.0 && opacity <= 1.0,
         'Opacity must be between 0.0 and 1.0.',
       );

  final num? width;
  final num? height;

  final List<Color>? gradient;
  List<Color> get initializedGradient => gradient ?? const [];

  final double opacity;

  double get effectiveOpacity => opacity.clamp(0.0, 1.0).toDouble();

  final bool inverse;

  final EdgeInsets padding;

  EdgeInsets get invertedPadding => EdgeInsets.only(
    top: padding.bottom,
    right: padding.left,
    bottom: padding.top,
    left: padding.right,
  );

  final EdgeInsets margin;

  EdgeInsets get invertedMargin => EdgeInsets.only(
    top: margin.bottom,
    right: margin.left,
    bottom: margin.top,
    left: margin.right,
  );
}

/// Base widget for own clipper.
abstract class ClipperView<O extends ClipperOptions> extends StatefulWidget {
  const ClipperView({super.key, required this.options, required this.child});

  final Widget child;

  final O options;
  O get o => options;

  @override
  State<ClipperView> createState() => ClipperViewState();
}

/// Base widget state for widget clipper.
class ClipperViewState extends State<ClipperView> {
  Color? color;

  List<Color>? gradient;
  List<Color>? invertedGradient;

  bool get needGradient => widget.o.effectiveOpacity > 0.0;

  void initContextState(BuildContext context) {
    final configuredGradient = widget.o.initializedGradient;

    color = configuredGradient.isEmpty
        ? Theme.of(context).primaryColor
        : configuredGradient.first;

    final baseGradient = configuredGradient.length < 2
        ? [color!, color!.brighten(36)]
        : configuredGradient;

    final opacity = widget.o.effectiveOpacity;
    gradient = [
      for (final baseColor in baseGradient)
        opacity == 1.0
            ? baseColor
            : baseColor.withValues(alpha: baseColor.a * opacity),
    ];
    invertedGradient = gradient!.reversed.toList();
  }

  /// ! If this method overriding call [initContextState] first.
  @override
  Widget build(BuildContext context) {
    initContextState(context);

    return Container(
      width: widget.o.width?.toDouble(),
      height: widget.o.height?.toDouble(),
      margin: widget.o.inverse ? widget.o.invertedMargin : widget.o.margin,
      child: clipped,
    );
  }

  /// Override this getter for own clipper.
  /// See [RectClipperView] for example.
  Widget get clipped => childForClip;

  Widget get childForClip => Container(
    padding: widget.o.inverse ? widget.o.invertedPadding : widget.o.padding,
    decoration: needGradient
        ? BoxDecoration(
            gradient: LinearGradient(
              colors: widget.o.inverse ? invertedGradient! : gradient!,
            ),
          )
        : null,
    child: widget.child,
  );
}
