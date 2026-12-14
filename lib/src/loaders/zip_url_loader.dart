import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import 'loader.dart';
import 'plain_url_loader.dart';
import 'zip_loader.dart';

/// The loader for load and trasform data from ZIP-archives from Internet.
class ZipUrlLoader extends ZipLoader {
  const ZipUrlLoader({required this.base}) : assert(base.length > 0);

  final String base;

  @override
  @mustCallSuper
  String get temporaryFolder => '${super.temporaryFolder}/zu';

  @override
  Loader get sourceLoader => PlainUrlLoader(base: base);

  // URLs are posix-style on every platform, unlike `p.join` results
  // on Windows.
  String url(String path) => p.posix.join(base, path);
}
