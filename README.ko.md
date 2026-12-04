# Dart / Flutter SDK · v0.3.0

[English](README.md)

Rust 서버에서 내 프로필을 조회하고 게시물을 신고하는 HTTP 클라이언트입니다. 서버가 SQLite에 신고를 저장하면 접수증을 받습니다.

## 설치

앱의 pubspec에 다음 Dart 패키지를 추가하고 `flutter pub get`을 실행하세요. 이 HTTP 클라이언트는 네이티브 플러그인 등록 없이 동작합니다.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.3.0
      path: flutter
```

## 프로필 조회와 신고

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
final profile = await api.getMe();
final receipt = await api.report(ReportRequest(targetId: 'post-42', reason: ReportReason.SPAM));
```

`package:sample_rust_core_flutter/api.dart`를 가져오세요. Android 에뮬레이터에서는 호스트 서버 주소로 `http://10.0.2.2:8080`을 사용합니다. 모바일 앱에 네트워크 권한을 주고 HTTPS나 디버그 전용 로컬 HTTP 설정을 사용하세요.

## 실행 예제

먼저 [Rust 서버](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)를 실행하세요. 서버에 설정한 `SAMPLE_API_TOKEN`을 예제 셸에도 설정하고 이 저장소의 기본 브랜치에서 아래 명령을 실행합니다. 주소는 `SAMPLE_API_ORIGIN`으로 바꿀 수 있고 기본값은 `http://127.0.0.1:8080`입니다.

```sh
cd example
dart pub get
dart run bin/report.dart
```

[실행 코드](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
