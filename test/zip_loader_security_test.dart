import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:cross_file_manager/cross_file_manager.dart';
import 'package:cross_file_manager/src/loaders/zip_loader.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('cfm_zip_security_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  test(
    'ZipLoader does not extract entries outside the archive directory',
    () async {
      final evilBytes = utf8.encode('evil');
      final flowBytes = utf8.encode('Hallo');
      final archive = Archive()
        ..addFile(ArchiveFile('../evil.txt', evilBytes.length, evilBytes))
        ..addFile(ArchiveFile('kb/flow.csv', flowBytes.length, flowBytes));
      final zipBytes = ZipEncoder().encode(archive);

      final sourceLoader = _MemoryLoader(
        tempDir: tempDir,
        files: {'test/fixtures/kb.zip': zipBytes},
      );
      final loader = _TestZipLoader(sourceLoader);

      final file = await loader.loadFile('test/fixtures/kb/flow.csv');
      expect(file, isNotNull);
      expect(file!.readAsStringSync(), 'Hallo');

      final evilFile = File(
        p.join(tempDir.path, 'cfm', 'zip', 'test', 'evil.txt'),
      );
      expect(
        evilFile.existsSync(),
        isFalse,
        reason: 'zip entry escaped its extraction directory',
      );
    },
  );
}

final class _TestZipLoader extends ZipLoader {
  const _TestZipLoader(this.source);

  final Loader source;

  @override
  Loader get sourceLoader => source;
}

final class _MemoryLoader extends Loader {
  const _MemoryLoader({required this.tempDir, required this.files});

  final Directory tempDir;
  final Map<String, List<int>> files;

  @override
  Future<bool> exists(String path) async => files.containsKey(path);

  @override
  Future<File?> loadFile(String path) async {
    final bytes = files[path];
    if (bytes == null) {
      return null;
    }

    final file = File(
      p.join(tempDir.path, 'memory', path.replaceAll('/', '_')),
    );
    file
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes);
    return file;
  }

  @override
  Future<String?> loadString(String path) async {
    throw UnimplementedError('not needed for zip source lookup');
  }

  @override
  Future<widgets.Image?> loadImageWidget(
    String path, {
    double? width,
    double? height,
    widgets.BoxFit? fit,
    widgets.ImageErrorWidgetBuilder? errorBuilder,
  }) async {
    throw UnimplementedError('not needed for zip source lookup');
  }
}
