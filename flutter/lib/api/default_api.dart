//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class DefaultApi {
  static final _policy = (wasm.Instance(wasm.Module(base64Decode('AGFzbQEAAAABBwFgAn9/AX8DAgEABAUBcAEBAQUDAQAQBx4CBm1lbW9yeQIAEXJlcG9ydF9jYW5fcmVwb3J0AAAKCQEHACAAIAFHCwAwBG5hbWUAExJyZXBvcnRfcG9saWN5Lndhc20BFAEAEXJlcG9ydF9jYW5fcmVwb3J0AE4JcHJvZHVjZXJzAghsYW5ndWFnZQEEUnVzdAAMcHJvY2Vzc2VkLWJ5AQVydXN0Yx4xLjEwMC4xICgyMGRkZDAxNzEgMjAyNi0xMS0yNSkAlAEPdGFyZ2V0X2ZlYXR1cmVzCCsLYnVsay1tZW1vcnkrD2J1bGstbWVtb3J5LW9wdCsWY2FsbC1pbmRpcmVjdC1vdmVybG9uZysKbXVsdGl2YWx1ZSsPbXV0YWJsZS1nbG9iYWxzKxNub250cmFwcGluZy1mcHRvaW50Kw9yZWZlcmVuY2UtdHlwZXMrCHNpZ24tZXh0').buffer))
      .exports['report_can_report'] as wasm.FunctionImportExportValue).ref;

  bool canReport(int first, int second) {
    RangeError.checkValueInInterval(first, -2147483648, 2147483647);
    RangeError.checkValueInInterval(second, -2147483648, 2147483647);
    return _policy([first, second]) != 0;
  }

  Future<AttachmentReceipt> uploadAttachment(String parentId, File file) async {
    final policy = await uploadPolicy();
    if (policy == null) throw StateError('Missing upload policy');
    final name = file.uri.pathSegments.last;
    final dot = name.lastIndexOf('.');
    final allowed = [...policy.imageExtensions, ...policy.videoExtensions];
    if (dot < 1 || !allowed.contains(name.substring(dot + 1).toLowerCase())) {
      throw FormatException('Unsupported file extension');
    }
    final size = await file.length();
    if (size > policy.maxBytes) throw RangeError('File exceeds the upload limit');
    final body = MultipartFile('file', file.openRead(), size, filename: name);
    final receipt = await sendAttachment(parentId, name, body);
    if (receipt == null) throw StateError('Missing attachment receipt');
    return receipt;
  }

  DefaultApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Performs an HTTP 'POST /rpc/getMe' operation and returns the [Response].
  Future<Response> getMeWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/rpc/getMe';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  Future<Me?> getMe() async {
    final response = await getMeWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Me',) as Me;
    
    }
    return null;
  }

  /// Performs an HTTP 'POST /rpc/report' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [ReportRequest] reportRequest (required):
  Future<Response> reportWithHttpInfo(ReportRequest reportRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/rpc/report';

    // ignore: prefer_final_locals
    Object? postBody = reportRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [ReportRequest] reportRequest (required):
  Future<ReportReceipt?> report(ReportRequest reportRequest,) async {
    final response = await reportWithHttpInfo(reportRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ReportReceipt',) as ReportReceipt;
    
    }
    return null;
  }

  /// Performs an HTTP 'POST /v1/reports/{parentId}/attachments' operation and returns the [Response].
  /// Parameters:
  ///
  /// * [String] parentId (required):
  ///
  /// * [String] filename (required):
  ///
  /// * [MultipartFile] body (required):
  Future<Response> sendAttachmentWithHttpInfo(String parentId, String filename, MultipartFile body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/reports/{parentId}/attachments'
      .replaceAll('{parentId}', Uri.encodeComponent(parentId));

    // ignore: prefer_final_locals
    Object? postBody = body;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'filename', filename));

    const contentTypes = <String>['application/octet-stream'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Parameters:
  ///
  /// * [String] parentId (required):
  ///
  /// * [String] filename (required):
  ///
  /// * [MultipartFile] body (required):
  Future<AttachmentReceipt?> sendAttachment(String parentId, String filename, MultipartFile body,) async {
    final response = await sendAttachmentWithHttpInfo(parentId, filename, body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AttachmentReceipt',) as AttachmentReceipt;
    
    }
    return null;
  }

  /// Performs an HTTP 'GET /v1/upload-policy' operation and returns the [Response].
  Future<Response> uploadPolicyWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/upload-policy';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  Future<UploadPolicy?> uploadPolicy() async {
    final response = await uploadPolicyWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'UploadPolicy',) as UploadPolicy;
    
    }
    return null;
  }
}
