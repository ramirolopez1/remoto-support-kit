# Building on Windows x64

Tools: rustc 1.99.1 (58cf8f9c3 2026-10-13), Visual Studio with C++, Flutter 3.44.9, vcpkg at commit `9e593bb18ea69cc5095e012465dcd675a822ed0d`, and `libclang` (set `LIBCLANG_PATH`).

1. `vcpkg install libvpx:x64-windows-static libyuv:x64-windows-static opus:x64-windows-static aom:x64-windows-static` and set `VCPKG_ROOT`.
2. `cargo install flutter_rust_bridge_codegen --version 1.80.1 --features uuid --locked` and `dart pub global activate ffigen --version 5.0.1`.
3. `flutter pub get` inside `flutter/` (the 3.44 source patches in `.github/patches/apply_flutter_3.44_source_patches.sh` are already applied in this tree).
4. `flutter_rust_bridge_codegen --rust-input ./src/flutter_ffi.rs --dart-output ./flutter/lib/generated_bridge.dart`
5. In `flutter/lib/generated_bridge.dart`, replace `ffi.NativeFunction<ffi.Bool Function(DartPort` with `ffi.NativeFunction<ffi.Uint8 Function(DartPort`.
6. Set `RS_PUB_KEY` to your server's public key. To use your own server, change `RENDEZVOUS_SERVERS` in `libs/hbb_common/src/config.rs`.
7. `cargo build --locked --features flutter --lib --release`
8. `cd flutter` and `flutter build windows --release`
9. Rename `rustdesk.exe` to `Remoto Support Kit.exe`.
