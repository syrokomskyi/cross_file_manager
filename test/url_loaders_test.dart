import 'package:cross_file_manager/cross_file_manager.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // URLs are posix-style on every platform; joining them with the host
  // path separator breaks every request on Windows.
  test('PlainUrlLoader joins the base url with forward slashes', () {
    const loader = PlainUrlLoader(base: 'https://example.com/files');
    expect(
      loader.url('docs/readme.md'),
      'https://example.com/files/docs/readme.md',
    );
  });

  test('ZipUrlLoader joins the base url with forward slashes', () {
    const loader = ZipUrlLoader(base: 'https://example.com/files');
    expect(
      loader.url('docs/archive.zip'),
      'https://example.com/files/docs/archive.zip',
    );
  });
}
