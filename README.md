# Dart / Flutter SDK

[한국어](README.ko.md)

Use `canReport` to check the viewer and author IDs from the feed locally. Call `report` to submit the report and receive a receipt. The server checks the same Rust rule against its database.

## Install

Add this Git dependency to your pubspec and run `flutter pub get`. Requires Dart 3.11+.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.4.0
      path: flutter
```

## Report a post

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
if (api.canReport(viewerId, authorId)) {
  final receipt = await api.report(ReportRequest(targetId: id, reason: ReportReason.SPAM));
}
```

## Run the example

Set `SAMPLE_API_TOKEN` to the running server’s token. The example uses `http://127.0.0.1:8080` by default. Set `SAMPLE_API_ORIGIN` to use another server.

```sh
cd example
dart pub get
dart run bin/report.dart
```

The attachment example uses the upload endpoints on the server’s main branch. Set `SAMPLE_ATTACHMENT` to an absolute file path for the CLI to check the server policy and attach the file after reporting.

[Example](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [GitHub Release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.4.0) · [Run the server](https://github.com/Rust-Inside/sample-server-sdk)
