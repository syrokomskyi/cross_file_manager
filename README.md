[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/warpgogol-mark.png) open engineering

Load files in Flutter apps without caring where they live: assets, the filesystem, URLs, Firebase, or inside zip archives — a chain of loaders tries each source by priority and returns the first hit as a string, file, or image.
Loader order is the priority order — the first loader that finds the path wins, and the rest are never asked.

API fingerprint:

```dart
final fm = await CrossFileManager.create(
  loaders: const [PlainAssetsLoader(), ZipAssetsLoader()],
);

final text = await fm.loadString('assets/config.json');
```

[![Pub version](https://img.shields.io/pub/v/cross_file_manager.svg)](https://pub.dev/packages/cross_file_manager)
[![CI](https://github.com/syrokomskyi/cross_file_manager/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/cross_file_manager/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/cross_file_manager)](https://pub.dev/packages/cross_file_manager/score)

[pub.dev](https://pub.dev/packages/cross_file_manager) | [API reference](https://pub.dev/documentation/cross_file_manager/latest/) | [Repository](https://github.com/syrokomskyi/cross_file_manager) | [License](https://github.com/syrokomskyi/cross_file_manager/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Flutter package `cross_file_manager` to this Flutter project.

Inspect the installed package version and public API. Use `package:cross_file_manager/cross_file_manager.dart` and the package's `CrossFileManager` with its loaders instead of handwritten asset-and-network fallback code while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Ship heavy assets as a zip archive:**

```text
Load game assets through `cross_file_manager` in a Flutter application.

Configure a manager that tries plain assets first and falls back to a zip archive, then load one text file and one image through it. Create minimal asset fixtures or use existing declared assets.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
flutter pub add cross_file_manager
```

Import it:

```dart
import 'package:cross_file_manager/cross_file_manager.dart';
```

Create `assets/config.json` with this content:

```json
{"answer": 42}
```

Declare it in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/config.json
```

Then load it through the asset loader:

```dart
final fm = await CrossFileManager.create(
  loaders: const [PlainAssetsLoader()],
);
final text = await fm.loadString('assets/config.json');
print(text);
```

The explicit fixture and asset declaration make the smoke path reproducible inside a Flutter project.

## Capability map

| Member | Kind | Description |
| --- | --- | --- |
| `CrossFileManager` | class | Entry point; created with an ordered loader chain. |
| `loadString` | method | File content as a string. |
| `loadFile` | method | File content as a `File`. |
| `loadImageUi` | method | Decoded `dart:ui` image. |
| `loadImageWidget` | method | Flutter `Image` widget. |
| `exists` | method | Whether any loader can find the path. |
| `existsInCache` | method | Whether the path is already cached. |
| `warmUp` | method | Loads a file into cache ahead of need. |
| `PlainAssetsLoader` | loader | Files bundled as Flutter assets. |
| `ZipAssetsLoader` | loader | Files inside zip archives bundled as assets. |
| `PlainFileLoader` | loader | Files on the local filesystem. |
| `ZipFileLoader` | loader | Files inside zip archives on the filesystem. |
| `PlainUrlLoader` | loader | Files downloaded from URLs. |
| `ZipUrlLoader` | loader | Files inside zip archives downloaded from URLs. |
| `PlainFirebaseLoader` | loader | Files in Firebase storage. |
| `ZipFirebaseLoader` | loader | Files inside zip archives in Firebase storage. |
| `CachedPlainFirebaseLoader` | loader | Firebase variant keeping downloads in cache. |
| `CachedZipFirebaseLoader` | loader | Zip-Firebase variant keeping downloads in cache. |
| `Loader` | abstract class | Contract for custom loaders — any data source can join the chain. |
| `AssetsCrossFileManager` | class | Ready-made singleton manager over plain and zip assets. |

## Usage

The examples assume the import:

```dart
import 'package:cross_file_manager/cross_file_manager.dart';
```

### How a request travels

![Request–response flow through the loader chain](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/request_response.webp)

A load request walks the chain in order: each loader either produces the file or declines, and the first hit is cached and returned.

![Direct path resolution](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/direct_path_to_file.webp)

With cache-aware loaders, a repeated request short-circuits to the cached copy:

![Direct path resolution with cache](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/direct_path_to_file_with_cache.webp)

Zip loaders add one indirection: the archive itself is fetched by the underlying source, and the requested file is extracted from it — the way to ship thousands of small files as one download.

![Path resolution through a zip archive](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/zip_path_to_file.webp)

### Configuring the chain

The constructor order defines the fallback order — assets first, then zip archives inside assets, then the filesystem, then the network:

```dart
final fm = await CrossFileManager.create(
  loaders: const [
    PlainAssetsLoader(),
    ZipAssetsLoader(),
    PlainFileLoader(),
    ZipFileLoader(),
    PlainUrlLoader(),
  ],
);
```

When the file is absent from assets, the next loader tries; when a level overrides a bundled file, placing `PlainFileLoader` first makes the override win. A custom source — Google Drive, Dropbox, an in-house CDN — joins the chain by subclassing `Loader`.

### Loading files

```dart
final text = await fm.loadString(path);
final file = await fm.loadFile(path);
final uiImage = await fm.loadImageUi(path);
final widget = await fm.loadImageWidget(path);
```

### Cache control

```dart
if (!await fm.existsInCache(path)) {
  await fm.warmUp(path);
}
```

`warmUp` pulls a file into cache before it is needed — the right tool for splash-screen prefetching.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

This is a Flutter package: image formats, the cache, and path resolution build on Flutter bindings, `flutter_cache_manager`, and `path_provider`. It does not run in a pure Dart VM program.

URL and Firebase loaders require connectivity and the corresponding platform setup; zip loaders pay an extraction cost on first access and amortize it through the cache.

The zip loaders locate archives through their underlying source loader — archive placement follows the same chain logic as the files themselves.

## Verification

CI runs on Flutter stable across Ubuntu, macOS, and Windows. The workflow checks formatting, runs static analysis, and executes unit tests. When the package ships agent skills under `skills/`, the workflow also validates them with `skills_lint`.

The workflow does not run Android, iOS, or web runtime tests; does not measure coverage; and does not test the lower Dart SDK bound or a minimum Flutter version.

See [Flutter CI](https://github.com/syrokomskyi/cross_file_manager/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/cross_file_manager/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/cross_file_manager/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/cross_file_manager/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/cross_file_manager/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/cross_file_manager/master/images/warpgogol-mark.png) open engineering
