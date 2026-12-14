# Example

This example demonstrates `title_widget` in a small Flutter application: a cover image is frosted through two `RectGlassTitle` widgets — one carrying the text "Forgotten Dreams", one carrying an icon — the scene shown as an animation in the package README.

## Prerequisites

- Flutter stable with a configured device, emulator, or desktop target.
- Package dependencies installed in the example directory.

## Run

From the package repository root:

```sh
cd example
flutter pub get
flutter run
```

The example declares its image assets in `example/pubspec.yaml`; the stacking and blur configuration is in `example/lib/main.dart`.
