# Changelog

All notable changes to the project `CrossFileManager` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased
- Deleted the vacuous `expect(true, isTrue)` placeholder test; the real loader coverage (zip, url) is unaffected.
- Removed the uninitialized warm-up memory-cache field, which could not be used successfully.
- Restored the documented Firebase loader wiring through `flutter_cache_manager_firebase`.
- Fixed zip extraction so archive entries cannot write outside their extraction directory.

- Fixed the zip asset lookup on Windows: logical asset paths inside zip archives are now joined with posix separators, as asset keys require on every platform.
- Fixed the url joining on Windows: both url loaders now join base urls with posix separators, as urls require on every platform.
- Added extraction tests with a zip fixture and url joining tests.

## 0.4.12

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.4.11

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, added a link to [CodeTriangle](https://codetriage.com), replaced badges with supported platforms to <https://badgen.net/pub>, etc.
- Upgraded dependencies.

## 0.4.10

- Fixed CI.

## 0.4.9

- Added a link to [CodeTriangle](https://codetriage.com) in `README`.
- Provided CodeFactor badge in `README`.
- Added emojis to **Usage** and **Welcome** sections in `README`.
- Changed a representation of supported platforms and SDKs in `README`.

## 0.4.8

- Enhanced image representations in `README`.
- Provided more badges to `README`.

## 0.4.7

- Added CI.
- Included screenshots.
- Provided badges to `README`.

## 0.4.4

- Updated `README`.

## 0.4.3

- Added a cover to `README`.
- Upgraded dependencies.

## 0.4.2

- Updated `README`.

## 0.4.1

- Upgraded libraries and analysis options.
- Corrected deprecated values.

## 0.4.0

- Upgraded SDK.

## 0.3.1

- Added documentation.

## 0.3.0

- Optimized when not use memory cache.
- Added a truncate log output for long string.
- Added Windows platform.
- Truncated long strings for log output.
- Upgraded dependencies.

## 0.2.0

- Added `PlainFileLoader` and `ZipFileLoader`.
- Implemented a load image into the format dart:ui.
- Fixed error when set `clear cache` option.
- Refactoring `MemoryCache`.
- Upgraded dependencies.

## 0.1.0

- Initial release.
