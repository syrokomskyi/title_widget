[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/title_widget/master/images/warpgogol-mark.png) open engineering

A Flutter widget for frosted-glass titles: text or any widget, blurred and tinted over a backdrop, clipped to rounded rectangles or free shapes, with gradient support — built as composable clipper and effect layers.
The glass effect reads what is behind the widget — it must be stacked over a backdrop, or there is nothing to frost.

API fingerprint:

```dart
const RectGlassTitle(
  text: 'Forgotten Dreams',
  effectOptions: GlassEffectOptions(blur: (12, 2)),
)
```

[![Pub version](https://img.shields.io/pub/v/title_widget.svg)](https://pub.dev/packages/title_widget)
[![CI](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/title_widget)](https://pub.dev/packages/title_widget/score)

[pub.dev](https://pub.dev/packages/title_widget) | [API reference](https://pub.dev/documentation/title_widget/latest/) | [Repository](https://github.com/syrokomskyi/title_widget) | [License](https://github.com/syrokomskyi/title_widget/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Flutter package `title_widget` to this Flutter project.

Inspect the installed package version and public API. Use `package:title_widget/title_widget.dart` and the package's title widgets instead of handwritten BackdropFilter composition while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Add a frosted-glass title over a cover image:**

```text
Add a frosted-glass title over a full-screen cover image with `title_widget` in a Flutter application.

Stack a `RectGlassTitle` over the image, tune the blur through `GlassEffectOptions`, use white text, and use an existing or newly declared asset.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
flutter pub add title_widget
```

Import it:

```dart
import 'package:flutter/material.dart';
import 'package:title_widget/title_widget.dart';
```

Stack a glass title over a color backdrop:

```dart
Stack(children: [
  Container(color: Colors.deepPurple),
  const RectGlassTitle(
    text: 'Forgotten Dreams',
    effectOptions: GlassEffectOptions(blur: (12, 2)),
    textColor: Colors.white,
  ),
]);
```

The color backdrop is enough to demonstrate the frost effect; no image asset is required.

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `RectGlassTitle` | widget | Ready-made title: glass effect inside a rounded-rectangle clip. |
| `GlassTitle` | widget | Glass title without a clipping shape — clip it yourself. |
| `Title` | abstract class | The composable base: clipper plus effect, both replaceable. |
| `text` / `widget` | parameters | The title content — a string or any widget, such as an icon. |
| `GlassEffectOptions` | class | Blur strength as an `(x, y)` record. |
| `RectClipperOptions` | class | Corner radius, gradient, opacity, and inversion of the rectangular clip. |
| `RectClipperView` | widget | The clip shape applied to any child — usable standalone. |
| `width` / `height` | parameters | Optional exact logical size of the composed title content. |
| `radius` / `borderRadius` | parameters | Scale the default artistic corners or replace them with an explicit shape. |
| `opacity` / `inverse` | parameters | Control the gradient alpha and mirror the rectangular composition. |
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

Blur is an `(x, y)` record — horizontal and vertical strengths tuned separately, `(2, 2)` by default. Corner shape, gradient, opacity, and inversion live in `RectClipperOptions`; a title with neither clipper nor effect customization is `GlassTitle`, ready for shapes you define yourself through the `Clipper` and `Effect` contracts.

`RectClipperOptions(radius: 18)` scales the default artistic corners, while an explicit `borderRadius` replaces that shape. `opacity` scales the clip gradient alpha and `0` disables the gradient. `inverse` mirrors the rectangular composition and reverses the gradient order. `width` and `height` on a title apply an exact logical size to the composed content before the effect and clip are applied.

Use the capability map for the main API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

This is a Flutter widget package; the frosted effect builds on `dart:ui` image filters through the `glass` package. It targets Flutter applications and does not apply to pure Dart programs.

Backdrop blur is a GPU-screen-space effect: several large blurred titles in one scene cost real frame time, especially on low-end devices. Prefer one title per viewport region and modest blur radii.

The widget is content-agnostic — text sizing, scaling, and localization stay with the surrounding application, exactly as with a plain `Text` widget.

## Verification

CI runs on Flutter stable across Ubuntu, macOS, and Windows. The workflow checks formatting, runs static analysis, and executes unit tests. When the package ships agent skills under `skills/`, the workflow also validates them with `skills_lint`.

The workflow does not run Android, iOS, or web runtime tests; does not measure coverage; and does not test the lower Dart SDK bound or a minimum Flutter version.

See [Flutter CI](https://github.com/syrokomskyi/title_widget/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/title_widget/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/title_widget/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/title_widget/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/title_widget/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/title_widget/master/images/warpgogol-mark.png) open engineering
