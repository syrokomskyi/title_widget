import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:title_widget/title_widget.dart';

Future<void> pumpHarness(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

Iterable<LinearGradient> clipperGradients(WidgetTester tester) {
  final containers = tester.widgetList<Container>(
    find.descendant(
      of: find.byType(RectClipperView),
      matching: find.byType(Container),
    ),
  );

  return containers
      .map((container) => container.decoration)
      .whereType<BoxDecoration>()
      .map((decoration) => decoration.gradient)
      .whereType<LinearGradient>();
}

void main() {
  group('clipper gradient contract', () {
    testWidgets('default positive opacity paints the gradient', (tester) async {
      await pumpHarness(tester, const RectClipperView(child: Text('title')));

      expect(clipperGradients(tester), isNotEmpty);
    });

    testWidgets('zero opacity omits the gradient', (tester) async {
      await pumpHarness(
        tester,
        const RectClipperView(
          options: RectClipperOptions(opacity: 0),
          child: Text('title'),
        ),
      );

      expect(clipperGradients(tester), isEmpty);
    });

    testWidgets('fractional opacity scales explicit gradient alpha', (
      tester,
    ) async {
      await pumpHarness(
        tester,
        const RectClipperView(
          options: RectClipperOptions(
            opacity: 0.5,
            gradient: [Colors.red, Colors.blue],
          ),
          child: Text('title'),
        ),
      );

      final gradient = clipperGradients(tester).single;
      expect(gradient.colors, hasLength(2));
      for (final color in gradient.colors) {
        expect(color.a, closeTo(0.5, 0.01));
      }
    });

    testWidgets('updated options replace the cached gradient', (tester) async {
      Widget view(List<Color> gradient) => RectClipperView(
        options: RectClipperOptions(gradient: gradient),
        child: const Text('title'),
      );

      await pumpHarness(tester, view(const [Colors.red, Colors.blue]));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(child: view(const [Colors.green, Colors.yellow])),
          ),
        ),
      );

      final gradient = clipperGradients(tester).single;
      expect(gradient.colors.first.toARGB32(), Colors.green.toARGB32());
      expect(gradient.colors.last.toARGB32(), Colors.yellow.toARGB32());
    });

    testWidgets('theme changes regenerate the default gradient', (
      tester,
    ) async {
      Widget harness(Color primaryColor) => MaterialApp(
        theme: ThemeData(primaryColor: primaryColor),
        themeAnimationStyle: AnimationStyle.noAnimation,
        home: const Scaffold(
          body: Center(child: RectClipperView(child: Text('title'))),
        ),
      );

      await tester.pumpWidget(harness(Colors.red));
      await tester.pumpWidget(harness(Colors.green));

      final gradient = clipperGradients(tester).single;
      final context = tester.element(find.byType(RectClipperView));
      expect(
        Theme.of(context).primaryColor.toARGB32(),
        Colors.green.toARGB32(),
      );
      expect(gradient.colors.first.toARGB32(), Colors.green.toARGB32());
    });
  });

  group('rectangular clip contract', () {
    testWidgets('radius scales the default artistic border shape', (
      tester,
    ) async {
      await pumpHarness(
        tester,
        const RectClipperView(
          options: RectClipperOptions(radius: 24),
          child: Text('title'),
        ),
      );

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      final borderRadius = clip.borderRadius as BorderRadius;
      expect(borderRadius.topRight, const Radius.circular(48));
      expect(borderRadius.bottomRight, const Radius.circular(72));
    });

    testWidgets('inverse transforms the configured border shape', (
      tester,
    ) async {
      const custom = BorderRadius.only(
        topLeft: Radius.circular(1),
        topRight: Radius.circular(2),
        bottomRight: Radius.circular(3),
        bottomLeft: Radius.circular(4),
      );

      await pumpHarness(
        tester,
        const RectClipperView(
          options: RectClipperOptions(inverse: true, borderRadius: custom),
          child: Text('title'),
        ),
      );

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      final borderRadius = clip.borderRadius as BorderRadius;
      expect(borderRadius.topLeft, custom.topRight);
      expect(borderRadius.topRight, custom.topLeft);
      expect(borderRadius.bottomRight, custom.bottomLeft);
      expect(borderRadius.bottomLeft, custom.bottomRight);
    });
  });

  group('title composition contract', () {
    testWidgets('width and height constrain the composed title', (
      tester,
    ) async {
      await pumpHarness(
        tester,
        const RectGlassTitle(text: 'sized', width: 120, height: 40),
      );

      final exactSizedBox = find.byWidgetPredicate(
        (widget) =>
            widget is SizedBox && widget.width == 120 && widget.height == 40,
      );
      expect(exactSizedBox, findsOneWidget);
      expect(tester.getSize(exactSizedBox), const Size(120, 40));
    });

    testWidgets('glass effect is present in the composed tree', (tester) async {
      await pumpHarness(tester, const RectGlassTitle(text: 'glass'));

      expect(find.byType(BackdropFilter), findsWidgets);
      expect(find.text('glass'), findsOneWidget);
    });

    testWidgets('widget content is rendered instead of text', (tester) async {
      await pumpHarness(
        tester,
        const RectGlassTitle(widget: Icon(Icons.hiking)),
      );

      expect(find.byType(Icon), findsOneWidget);
    });

    test('text-only styling is rejected for widget content', () {
      expect(
        () => RectGlassTitle(
          widget: const Icon(Icons.hiking),
          textColor: Colors.white,
        ),
        throwsA(isA<AssertionError>()),
      );
    });
  });
}
