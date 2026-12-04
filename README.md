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
      ref: v0.5.0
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

## Attach a photo or video

Use `api.uploadPolicy()` to populate the picker. Pass the report ID and selected file (`dart:io File`) to the same client. The SDK checks the latest policy and returns an `attachmentId` after uploading.

```dart
final attachment = await api.uploadAttachment(receipt!.reportId, file);
```

## Run the example

Set `SAMPLE_API_TOKEN` to the running server’s token. The example uses `http://127.0.0.1:8080` by default. Set `SAMPLE_API_ORIGIN` to use another server.

```sh
cd example
dart pub get
dart run bin/report.dart
```

To attach a file from the CLI, set `SAMPLE_ATTACHMENT` to its absolute path before running the example.

[Example](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [GitHub Release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.5.0) · [Run the server](https://github.com/Rust-Inside/sample-server-sdk)
