import 'dart:io';

import 'package:cross_file_manager/cross_file_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('cfm_zip_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  // The logical asset path segments must be joined with forward slashes:
  // asset keys are posix-style on every platform, while `package:path`
  // joins with backslashes on Windows — breaking the zip lookup there.
  test('ZipAssetsLoader extracts a file from an asset zip archive', () async {
    const loader = ZipAssetsLoader();
    final file = await loader.loadFile('test/fixtures/kb/flow.csv');
    expect(file, isNotNull, reason: 'zip lookup chain returned null');
    expect(file!.existsSync(), isTrue);
    expect(file.readAsStringSync(), contains('Hallo'));
  });

  test('ZipAssetsLoader reports a missing file as null', () async {
    const loader = ZipAssetsLoader();
    final file = await loader.loadFile('test/fixtures/kb/absent.csv');
    expect(file, isNull);
  });
}
