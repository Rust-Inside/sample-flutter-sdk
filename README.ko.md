# Dart / Flutter SDK

[English](README.md)

SDK의 `canReport`는 피드에서 받은 사용자·작성자 ID로 Rust 규칙을 실행합니다. `report`는 서버에 신고를 보내고 접수증을 반환합니다.

## 설치

Dart 3.11 이상에서 pubspec에 아래 의존성을 추가하고 `flutter pub get`을 실행하세요.

```yaml
dependencies:
  sample_rust_core_flutter:
    git:
      url: https://github.com/Rust-Inside/sample-flutter-sdk.git
      ref: v0.5.0
      path: flutter
```

## 신고하기

```dart
final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
if (api.canReport(viewerId, authorId)) {
  final receipt = await api.report(ReportRequest(targetId: id, reason: ReportReason.SPAM));
}
```

## 사진·동영상 첨부

파일 선택기에 표시할 확장자와 크기 제한은 `api.uploadPolicy()`로 조회합니다. 신고 접수번호와 선택한 파일(`dart:io File`)을 넘기면 SDK가 최신 정책을 확인하고 파일을 전송합니다. 반환값의 `attachmentId`가 첨부 번호입니다.

```dart
final attachment = await api.uploadAttachment(receipt!.reportId, file);
```

## 예제 실행

실행 중인 서버와 같은 `SAMPLE_API_TOKEN`을 설정하세요. 기본 주소는 `http://127.0.0.1:8080`이며 `SAMPLE_API_ORIGIN`으로 바꿀 수 있습니다.

```sh
cd example
dart pub get
dart run bin/report.dart
```

CLI에서 파일을 첨부하려면 실행 전에 `SAMPLE_ATTACHMENT`에 파일의 절대 경로를 설정하세요.

[예제 코드](https://github.com/Rust-Inside/sample-flutter-sdk/blob/main/example/bin/report.dart) · [GitHub Release](https://github.com/Rust-Inside/sample-flutter-sdk/releases/tag/v0.5.0) · [서버 실행](https://github.com/Rust-Inside/sample-server-sdk)
