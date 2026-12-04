# Dart / Flutter SDK · v0.3.0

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

## Read a profile and report a post

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
final profile = await api.getMe();
final receipt = await api.report(ReportRequest(targetId: 'post-42', reason: ReportReason.SPAM));
```

Import `package:sample_rust_core_flutter/api.dart`. The receipt confirms the server saved the report in SQLite. On mobile, enable network access and use HTTPS or allow local HTTP in debug builds. Android emulators reach the host at `http://10.0.2.2:8080`.

## Run the example

Start the [Rust server](https://github.com/Rust-Inside/sample-rust-core). Set the same `SAMPLE_API_TOKEN` in your shell and run the example from main. `SAMPLE_API_ORIGIN` defaults to `http://127.0.0.1:8080`.

```sh
cd example
dart pub get
dart run bin/report.dart
```

[Example source](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
