# Dart / Flutter SDK · v0.3.0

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

## 프로필 조회와 신고

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
final profile = await api.getMe();
final receipt = await api.report(ReportRequest(targetId: 'post-42', reason: ReportReason.SPAM));
```

`package:sample_rust_core_flutter/api.dart`를 import하세요. 신고가 SQLite에 저장되면 서버가 접수증을 돌려줍니다. 모바일에서는 네트워크 권한을 설정하고 HTTPS를 쓰세요. 디버그 빌드에서 로컬 HTTP를 허용하면 Android 에뮬레이터에서 `http://10.0.2.2:8080`으로 접속할 수 있습니다.

## 실행 예제

[Rust 서버](https://github.com/Rust-Inside/sample-rust-core/blob/main/README.ko.md)를 실행하세요. 예제는 main 브랜치에서 서버와 같은 `SAMPLE_API_TOKEN`을 사용합니다. `SAMPLE_API_ORIGIN` 기본값은 `http://127.0.0.1:8080`입니다.

```sh
cd example
dart pub get
dart run bin/report.dart
```

[실행 코드](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [v0.3.0 릴리스](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.3.0) · [MIT](LICENSE)
