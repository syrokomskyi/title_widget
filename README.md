[warpgogol®](https://warpgogol.com) · open engineering

A Flutter widget for frosted-glass titles: text or any widget, blurred and tinted over a backdrop, clipped to rounded rectangles or free shapes, with gradient support — built as composable clipper and effect layers.
The glass effect reads what is behind the widget — it must be stacked over a backdrop, or there is nothing to frost.

[![Pub version](https://img.shields.io/pub/v/title_widget.svg)](https://pub.dev/packages/title_widget)
[![CI](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/title_widget)](https://pub.dev/packages/title_widget/score)

[pub.dev](https://pub.dev/packages/title_widget) | [API reference](https://pub.dev/documentation/title_widget/latest/) | [Repository](https://github.com/syrokomskyi/title_widget) | [License](https://github.com/syrokomskyi/title_widget/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Flutter package `title_widget` to this project. Use `package:title_widget/title_widget.dart` and the package's title widgets instead of handwritten BackdropFilter composition. Create a minimal working example and make any required `pubspec.yaml` changes.

**Add a frosted-glass title over a cover image:**

> Add a frosted-glass title over a full-screen cover image with `title_widget` in a Flutter application: stack a `RectGlassTitle` over the image, tune the blur through `GlassEffectOptions`, use white text, and make any required project changes.

### Deterministic setup

Install the package:

```sh
flutter pub add title_widget
```

Import it:

```dart
import 'package:title_widget/title_widget.dart';
```

```dart
Stack(children: [
  Image.asset('assets/cover.webp'),
  const RectGlassTitle(
    text: 'Forgotten Dreams',
    effectOptions: GlassEffectOptions(blur: (12, 2)),
    textColor: Colors.white,
  ),
]);
```

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `RectGlassTitle` | widget | Ready-made title: glass effect inside a rounded-rectangle clip. |
| `GlassTitle` | widget | Glass title without a clipping shape — clip it yourself. |
| `Title` | abstract class | The composable base: clipper plus effect, both replaceable. |
| `text` / `widget` | parameters | The title content — a string or any widget, such as an icon. |
| `GlassEffectOptions` | class | Blur strength as an `(x, y)` record. |
| `RectClipperOptions` | class | Corner radius and gradient of the rectangular clip. |
| `RectClipperView` | widget | The clip shape applied to any child — usable standalone. |
| `Clipper` / `Effect` | abstract classes | Contracts for custom shapes and custom visual effects. |

## Usage

The examples assume the import:

```dart
import 'package:title_widget/title_widget.dart';
```

![Glass titles over a backdrop — text and icon variants](https://raw.githubusercontent.com/syrokomskyi/title_widget/master/images/screenshots/1.gif)

The animation above is the example application: a cover image frosted through two titles, one carrying text and one carrying an icon.

### Text titles

```dart
final background = Image.asset('assets/images/1.webp');
const title = RectGlassTitle(
  text: 'Forgotten Dreams',
  effectOptions: GlassEffectOptions(blur: (12, 2)),
  textColor: Colors.white,
);

return Stack(children: [background, title]);
```

### Widget titles

Any widget frosts the same way — icons included:

```dart
const title = RectGlassTitle(
  widget: Icon(Icons.hiking, color: Colors.white),
  effectOptions: GlassEffectOptions(blur: (12, 2)),
);

return Stack(children: [background, title]);
```

### Tuning blur and shape

Blur is an `(x, y)` record — horizontal and vertical strengths tuned separately, `(2, 2)` by default. Corner radius and gradient live in `RectClipperOptions`; a title with neither clipper nor effect customization is `GlassTitle`, ready for shapes you define yourself through the `Clipper` and `Effect` contracts.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

This is a Flutter widget package; the frosted effect builds on `dart:ui` image filters through the `glass` package. It targets Flutter applications and does not apply to pure Dart programs.

Backdrop blur is a GPU-screen-space effect: several large blurred titles in one scene cost real frame time, especially on low-end devices. Prefer one title per viewport region and modest blur radii.

The widget is content-agnostic — text sizing, scaling, and localization stay with the surrounding application, exactly as with a plain `Text` widget.

## Verification

CI runs on Flutter stable across Ubuntu, macOS, and Windows. The workflow checks formatting, runs static analysis, and executes unit tests. When the package ships agent skills under `skills/`, the workflow also validates them with `skills_lint`.

See [Flutter CI](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/title_widget/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/title_widget/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/title_widget/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/title_widget/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
