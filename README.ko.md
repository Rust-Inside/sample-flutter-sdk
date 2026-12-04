# Dart / Flutter SDK

[English](README.md)

Dart와 Flutter에서 Rust API를 호출합니다. 네이티브 플러그인 등록은 필요 없습니다.

## 설치

앱의 pubspec에 패키지를 추가하고 `flutter pub get`을 실행하세요.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.3.0
      path: flutter
```

## 앱과 서버의 신고 규칙

Dart CLI 예제는 macOS·Linux에서 dart:ffi로 해당 OS용 Rust 라이브러리를 불러옵니다. 앱과 서버는 같은 Rust 함수로 본인 글 신고를 막습니다.

```dart
if (canReport(viewerId, authorId)) {
  final receipt = await api.report(ReportRequest(targetId: id, reason: ReportReason.SPAM));
}
```

모바일 앱에서는 기기용 라이브러리를 번들에 포함하세요. Android 에뮬레이터의 호스트 주소는 `10.0.2.2`입니다. 네트워크 권한과 HTTPS 또는 디버그 전용 로컬 HTTP 설정이 필요합니다.

## 실행 예제

이 저장소 옆에 [sample-rust-core](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)의 main을 받아 실행하세요. rustup이 필요합니다. 예제 셸에도 서버와 같은 `SAMPLE_API_TOKEN`을 설정합니다. `SAMPLE_API_ORIGIN` 기본값은 `http://127.0.0.1:8080`입니다.

```sh
bash ../sample-rust-core/scripts/build-policy.sh native example/vendor
cd example
dart pub get
dart run bin/report.dart
```

[실행 코드](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
