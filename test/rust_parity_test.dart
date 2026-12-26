import 'dart:io';
import 'dart:typed_data';

import 'package:milad_app/core/file_digest.dart';
import 'package:milad_app/core/rust_core.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart'
    show ExternalLibrary;
import 'package:flutter_test/flutter_test.dart';

/// Calls the locally built Rust core over FFI and checks that file SHA-256
/// matches the pure Dart (package:crypto) result.
///
/// The AP protocol (DH / Shannon / key derivation) is now used only inside
/// Rust, and its reference vectors are covered by Rust unit tests
/// (`rust/milad_core/tests/fixtures/ap_vectors.txt`). Requires
/// `cargo build --release` first; skipped when there is no dynamic library.
void main() {
  final library = File(
    Platform.isWindows
        ? 'rust/milad_core/target/release/rust_lib_milad.dll'
        : Platform.isMacOS
        ? 'rust/milad_core/target/release/librust_lib_milad.dylib'
        : 'rust/milad_core/target/release/librust_lib_milad.so',
  );
  final skip = library.existsSync()
      ? null
      : '未编译 Rust 核心（cargo build --release）';

  test('文件 SHA-256：Rust FFI 与 package:crypto 一致', () async {
    final file = File('${Directory.systemTemp.path}/milad_rust_parity.bin')
      ..writeAsBytesSync(
        Uint8List.fromList(List.generate(300, (i) => (i * 37 + 11) & 0xff)),
      );
    // Without Rust loaded, sha256OfFile uses package:crypto
    expect(RustCore.ready, isFalse);
    final dartDigest = await sha256OfFile(file);

    await RustCore.initialize(
      exitOnFailure: false,
      externalLibrary: ExternalLibrary.open(library.absolute.path),
    );
    expect(RustCore.ready, isTrue);
    expect(await sha256OfFile(file), dartDigest);
    file.deleteSync();
  }, skip: skip);
}
