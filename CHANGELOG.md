# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifact to 1.0.0 as part of the same fleet-wide reset.
- Made `radius` scale the default artistic rectangular shape, preserved custom shapes in inverse mode, and implemented `width`/`height` sizing on titles.
- Derived gradient colors are recomputed when options or themes change instead of keeping stale state.
- Pinned `material_ui` and aligned Dart/Flutter environment metadata.

### Fixed

- Restored the advertised clip gradient: positive opacity now paints it, zero disables it, and fractional values scale gradient alpha.
- Invalid `brighten` percentages now throw `ArgumentError` outside debug mode.
- Corrected text-only parameter validation for widget titles.
- Made the example path relocation-safe and added deterministic widget-contract coverage.

## 0.4.5

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Deleted the vacuous placeholder test and upgraded dependencies.

## 0.4.4

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.4.3

### Docs

- Iterated on README presentation, badges, and semver metadata.

### CI/Infra

- Upgraded dependencies.

## 0.4.2

### Docs

- Improved screenshot presentation.

### CI/Infra

- Improved GitHub CI.

## 0.4.1

### Docs

- Added a screenshot, badges, issue/PR templates, and fixed a README link.

### CI/Infra

- Added GitHub CI.

## 0.4.0

### Added

- Enhanced `Title` with arbitrary widget support.

### Docs

- Updated README and screenshot.

## 0.3.1

### Fixed

- Fixed the repository link.

### Docs

- Updated README.

## 0.3.0

### Added

- Added `textScaler` to `Title` widgets.

## 0.2.0

### Added

- Added `textStyle` and `textColor` to `Title` widgets.

## 0.1.0

### Added

- Initial release.
