# Changelog

All notable changes to the project `TitleWidget` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Restored the advertised clip gradient: positive opacity now paints it, zero disables it, and fractional values scale gradient alpha.
- Made `radius` scale the default artistic rectangular shape, preserved custom shapes in inverse mode, and implemented `width`/`height` sizing on titles.
- Recomputed derived gradient colors when options or themes change instead of keeping stale state.
- Made invalid `brighten` percentages throw `ArgumentError` outside debug mode and corrected text-only parameter validation for widget titles.
- Pinned `material_ui`, aligned Dart/Flutter environment metadata, made the example path relocation-safe, and added deterministic widget-contract coverage.

## 0.4.5
- Deleted the vacuous `expect(true, isTrue)` placeholder test; the package honestly has no test coverage today.

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.4.4

- Changed the style for shields in `README`.
- Added a link to [Awesome Flutter](https://github.com/Solido/awesome-flutter) in `example/README`.
- Stabilized CI for tests.
- Excluded some folders from the analysis.
- Updated cover.

## 0.4.3

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, etc.
- Replaced badges with supported platforms to <https://badgen.net/pub>.
- Added note to `pubspec.yaml` about version: compatible with <https://semver.org>.
- Upgraded dependencies.

## 0.4.2

- Provided a better screenshot representation in `README`.
- Enhanced GitHub CI.

## 0.4.1

- Added GitHub CI.
- Included templates for issues and pull requests.
- Provided a screenshot.
- Added badges to `README`.
- Fixed a link into `README`.

## 0.4.0

- Enhanced `Title` with `Widget`.
- Updated `README`s and screenshot.

## 0.3.1

- Fixed a link to repository.
- Updated `README`.

## 0.3.0

- Added `textScaler` to `Title` widgets.

## 0.2.0

- Added `textStyle` and `textColor` to `Title` widgets.

## 0.1.0

- Initial release.
