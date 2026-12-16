import 'dart:io';

import 'package:cross_file_manager/cross_file_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager_firebase/flutter_cache_manager_firebase.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final tempDir = Directory.systemTemp.createTempSync('cfm_firebase_test');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => tempDir.path,
      );

  test('PlainFirebaseLoader wires the Firebase cache manager', () {
    const loader = PlainFirebaseLoader();

    expect(loader.cacheManager, isA<FirebaseCacheManager>());
  });
}
