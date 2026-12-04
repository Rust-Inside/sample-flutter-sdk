import 'dart:io';
import 'package:sample_rust_core_flutter/api.dart';

Future<void> main() async {
  final token = Platform.environment['SAMPLE_API_TOKEN'];
  if (token == null || token.isEmpty) throw StateError('Set SAMPLE_API_TOKEN');
  final origin = Platform.environment['SAMPLE_API_ORIGIN'] ?? 'http://127.0.0.1:8080';
  final auth = ApiKeyAuth('header', 'Authorization')..apiKey = 'Bearer $token';
  final api = DefaultApi(ApiClient(basePath: origin, authentication: auth));
  final profile = await api.getMe();
  final receipt = await api.report(ReportRequest(targetId: 'post-42', reason: ReportReason.SPAM));
  if (profile == null || receipt == null) throw StateError('Missing RPC response');
  print('${profile.displayName} · ${receipt.reportId}');
}
