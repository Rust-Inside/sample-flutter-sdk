//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AttachmentReceipt {
  /// Returns a new [AttachmentReceipt] instance.
  AttachmentReceipt({
    required this.attachmentId,
  });

  String attachmentId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AttachmentReceipt &&
    other.attachmentId == attachmentId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (attachmentId.hashCode);

  @override
  String toString() => 'AttachmentReceipt[attachmentId=$attachmentId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'attachment_id'] = this.attachmentId;
    return json;
  }

  /// Returns a new [AttachmentReceipt] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AttachmentReceipt? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AttachmentReceipt[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AttachmentReceipt[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AttachmentReceipt(
        attachmentId: mapValueOfType<String>(json, r'attachment_id')!,
      );
    }
    return null;
  }

  static List<AttachmentReceipt> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AttachmentReceipt>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AttachmentReceipt.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AttachmentReceipt> mapFromJson(dynamic json) {
    final map = <String, AttachmentReceipt>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AttachmentReceipt.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AttachmentReceipt-objects as value to a dart map
  static Map<String, List<AttachmentReceipt>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AttachmentReceipt>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AttachmentReceipt.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'attachment_id',
  };
}

