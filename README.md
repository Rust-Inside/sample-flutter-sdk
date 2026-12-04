# Dart / Flutter SDK

[한국어](README.ko.md)

Call the Rust API from Dart or Flutter without registering a native plugin.

## Installation

Add this dependency to the app’s pubspec and run `flutter pub get`.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.3.0
      path: flutter
```

## Shared report rule

The Dart CLI example loads the host Rust library through dart:ffi on macOS or Linux. Both the app and the server use that function to reject self-reports.

```dart
if (canReport(viewerId, authorId)) {
  final receipt = await api.report(ReportRequest(targetId: id, reason: ReportReason.SPAM));
}
```

Bundle a device build of the library for mobile apps. Android emulators reach the host at `10.0.2.2`. Enable network access and use HTTPS or debug-only local HTTP.

## Run the example

Clone [sample-rust-core](https://github.com/Rust-Inside/sample-rust-core) next to this repository and run its main branch. Install rustup. Set the same `SAMPLE_API_TOKEN` in the example shell. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
bash ../sample-rust-core/scripts/build-policy.sh native example/vendor
cd example
dart pub get
dart run bin/report.dart
```

[Example source](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
