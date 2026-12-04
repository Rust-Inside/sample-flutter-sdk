import 'dart:convert';
import 'dart:io';

import 'package:sample_rust_core_flutter/api.dart';
import 'report_media_client.dart';

Future<void> main() async {
  final token = Platform.environment['SAMPLE_API_TOKEN'];
  if (token == null || token.isEmpty) throw StateError('Set SAMPLE_API_TOKEN');
  final origin =
      Platform.environment['SAMPLE_API_ORIGIN'] ?? 'http://127.0.0.1:8080';
  final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
  final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
  final profile = await api.getMe();
  if (profile == null) throw StateError('Missing profile');
  final client = HttpClient();
  try {
    final request = await client.getUrl(
      Uri.parse(origin).resolve('/v1/report-feed'),
    );
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    final response = await request.close();
    if (response.statusCode != 200)
      throw HttpException('Feed returned HTTP ${response.statusCode}');
    final feed = jsonDecode(
      await utf8.decoder.bind(response).join(),
    ) as Map<String, dynamic>;
    for (final post in feed['posts'] as List) {
      final id = post['id'] as String;
      if (!api.canReport(feed['viewer_id'] as int, post['author_id'] as int)) {
        print('Skipped $id');
        continue;
      }
      final receipt = await api.report(
        ReportRequest(targetId: id, reason: ReportReason.SPAM),
      );
      if (receipt == null) throw StateError('Missing receipt');
      print('${profile.displayName} · ${receipt.reportId}');
      final path = Platform.environment['SAMPLE_ATTACHMENT'];
      if (path != null && path.isNotEmpty) {
        final media = ReportMediaClient(Uri.parse(origin), token, client);
        final id = await media.upload(receipt.reportId, File(path));
        print('Attachment $id');
      }
    }
  } finally {
    client.close(force: true);
  }
}
