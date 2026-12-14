# Example

This example demonstrates `cross_file_manager` in a small Flutter application: files are loaded through plain and zip asset loaders, with screenshots of the demos shipped in the package repository.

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

The example declares its assets — including zip archives — in `example/pubspec.yaml`; the loader-chain configuration is in `example/lib/main.dart`.
