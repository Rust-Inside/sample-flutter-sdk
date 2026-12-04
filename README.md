# Dart / Flutter SDK · v0.3.0

[한국어](README.ko.md)

Use this HTTP client to read the signed-in profile and submit a post report. The Rust server saves the report in SQLite and returns a receipt.

## Installation

Add the Dart package to the app’s pubspec, then run `flutter pub get`. The HTTP client runs without native plugin registration.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.3.0
      path: flutter
```

## Read a profile and report a post

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
final profile = await api.getMe();
final receipt = await api.report(ReportRequest(targetId: 'post-42', reason: ReportReason.SPAM));
```

Import `package:sample_rust_core_flutter/api.dart`. From an Android emulator, use `http://10.0.2.2:8080` for a server on the host. On mobile, grant the app network access and use HTTPS or configure debug-only local HTTP access.

## Run the example

Start the [Rust server](https://github.com/Rust-Inside/sample-rust-core), set the same `SAMPLE_API_TOKEN` in the example shell, and run from the default branch of this repository. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
cd example
dart pub get
dart run bin/report.dart
```

[Example source](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
