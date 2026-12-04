import 'dart:convert';
import 'dart:io';

class ReportMediaClient {
  ReportMediaClient(this.origin, this.token, this.http);
  final Uri origin;
  final String token;
  final HttpClient http;

  Future<({List<String> extensions, int maxBytes})> policy() async {
    final request = await http.getUrl(origin.resolve('/v1/upload-policy'));
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    final data = await _response(request);
    return (
      extensions: [
        ...data['image_extensions'],
        ...data['video_extensions'],
      ].cast<String>(),
      maxBytes: data['max_bytes'] as int,
    );
  }

  Future<String> upload(String reportId, File file) async {
    final rules = await policy();
    final name = file.uri.pathSegments.last;
    final dot = name.lastIndexOf('.');
    if (dot < 1 ||
        !rules.extensions.contains(name.substring(dot + 1).toLowerCase())) {
      throw FormatException('Unsupported file extension');
    }
    final size = await file.length();
    if (size > rules.maxBytes) throw FormatException('File too large');
    final url = origin.replace(
      pathSegments: ['v1', 'reports', reportId, 'attachments'],
      queryParameters: {'filename': name},
    );
    final request = await http.postUrl(url);
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    request.headers.contentType = ContentType.binary;
    request.contentLength = size;
    await request.addStream(file.openRead());
    return (await _response(request))['attachment_id'] as String;
  }

  Future<Map<String, dynamic>> _response(HttpClientRequest request) async {
    final response = await request.close();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      await response.drain<void>();
      throw HttpException('Media request returned HTTP ${response.statusCode}');
    }
    return jsonDecode(await utf8.decoder.bind(response).join())
        as Map<String, dynamic>;
  }
}
