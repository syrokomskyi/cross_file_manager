# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Fixed

- Constrained the transitive `platform` dependency to `^3.2.0` so lower-resolution installs no longer compile against `platform` 3.0.0, which references the removed `Platform.packageRoot` API on current SDKs.

## 1.1.1

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `path` `^1.9.1`.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.13.0 <4.0.0` for the current runtime dependency line.
- Raised the minimum Flutter constraint to `>=3.47.0` for the current Flutter package dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `material_ui` `^1.14.0`, `path` `>=1.9.1 <3.0.0`.
- Removed unused direct development dependencies: `test`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifact to 2.0.0 as part of the same fleet-wide reset.
- Applied the current Flutter tool's Windows scaffold migration in the example so local builds no longer rewrite the runner project.

### Security

- Zip extraction now prevents archive entries from writing outside their extraction directory.

### Fixed

- Restored the documented Firebase loader wiring through `flutter_cache_manager_firebase`.
- Zip asset lookup on Windows now joins logical asset paths with POSIX separators, as asset keys require on every platform.
- Both URL loaders now join base URLs with POSIX separators on Windows.
- Removed the uninitialized warm-up memory-cache field and the vacuous placeholder test.
- Added extraction tests with a zip fixture and URL-joining tests.

## 0.4.12

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.4.11

### Docs

- Iterated on README presentation and platform metadata.

### CI/Infra

- Upgraded dependencies.

## 0.4.10

### CI/Infra

- Fixed CI.

## 0.4.9

### Docs

- Added contribution, quality, platform, and SDK information to README.

## 0.4.8

### Docs

- Improved image and badge presentation.

## 0.4.7

### Docs

- Added screenshots and badges.

### CI/Infra

- Added CI.

## 0.4.4

### Docs

- Updated README.

## 0.4.3

### Docs

- Added cover artwork.

### CI/Infra

- Upgraded dependencies.

## 0.4.2

### Docs

- Updated README.

## 0.4.1

### CI/Infra

- Upgraded libraries and analysis options; corrected deprecated values.

## 0.4.0

### CI/Infra

- Upgraded the SDK constraint.

## 0.3.1

### Docs

- Added documentation.

## 0.3.0

### Added

- Added Windows platform support.

### Changed

- Optimized behavior when memory cache is not used and truncated long log output.

### CI/Infra

- Upgraded dependencies.

## 0.2.0

### Added

- Added `PlainFileLoader` and `ZipFileLoader`.
- Implemented loading images into `dart:ui` format.

### Fixed

- Fixed the clear-cache option and refactored `MemoryCache`.

### CI/Infra

- Upgraded dependencies.

## 0.1.0

### Added

- Initial release.
