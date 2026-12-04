//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ReportReceipt {
  /// Returns a new [ReportReceipt] instance.
  ReportReceipt({
    required this.reportId,
    required this.reporterId,
    required this.targetId,
    required this.reason,
  });

  String reportId;

  String reporterId;

  String targetId;

  ReportReason reason;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ReportReceipt &&
    other.reportId == reportId &&
    other.reporterId == reporterId &&
    other.targetId == targetId &&
    other.reason == reason;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (reportId.hashCode) +
    (reporterId.hashCode) +
    (targetId.hashCode) +
    (reason.hashCode);

  @override
  String toString() => 'ReportReceipt[reportId=$reportId, reporterId=$reporterId, targetId=$targetId, reason=$reason]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'report_id'] = this.reportId;
      json[r'reporter_id'] = this.reporterId;
      json[r'target_id'] = this.targetId;
      json[r'reason'] = this.reason;
    return json;
  }

  /// Returns a new [ReportReceipt] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ReportReceipt? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ReportReceipt[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ReportReceipt[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ReportReceipt(
        reportId: mapValueOfType<String>(json, r'report_id')!,
        reporterId: mapValueOfType<String>(json, r'reporter_id')!,
        targetId: mapValueOfType<String>(json, r'target_id')!,
        reason: ReportReason.fromJson(json[r'reason'])!,
      );
    }
    return null;
  }

  static List<ReportReceipt> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ReportReceipt>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ReportReceipt.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ReportReceipt> mapFromJson(dynamic json) {
    final map = <String, ReportReceipt>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ReportReceipt.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ReportReceipt-objects as value to a dart map
  static Map<String, List<ReportReceipt>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ReportReceipt>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ReportReceipt.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'report_id',
    'reporter_id',
    'target_id',
    'reason',
  };
}

