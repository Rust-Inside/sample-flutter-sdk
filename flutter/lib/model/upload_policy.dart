//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UploadPolicy {
  /// Returns a new [UploadPolicy] instance.
  UploadPolicy({
    this.imageExtensions = const [],
    this.videoExtensions = const [],
    required this.maxBytes,
  });

  List<String> imageExtensions;

  List<String> videoExtensions;

  int maxBytes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is UploadPolicy &&
    _deepEquality.equals(other.imageExtensions, imageExtensions) &&
    _deepEquality.equals(other.videoExtensions, videoExtensions) &&
    other.maxBytes == maxBytes;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (imageExtensions.hashCode) +
    (videoExtensions.hashCode) +
    (maxBytes.hashCode);

  @override
  String toString() => 'UploadPolicy[imageExtensions=$imageExtensions, videoExtensions=$videoExtensions, maxBytes=$maxBytes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'image_extensions'] = this.imageExtensions;
      json[r'video_extensions'] = this.videoExtensions;
      json[r'max_bytes'] = this.maxBytes;
    return json;
  }

  /// Returns a new [UploadPolicy] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UploadPolicy? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "UploadPolicy[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "UploadPolicy[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UploadPolicy(
        imageExtensions: json[r'image_extensions'] is Iterable
            ? (json[r'image_extensions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        videoExtensions: json[r'video_extensions'] is Iterable
            ? (json[r'video_extensions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        maxBytes: mapValueOfType<int>(json, r'max_bytes')!,
      );
    }
    return null;
  }

  static List<UploadPolicy> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UploadPolicy>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UploadPolicy.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UploadPolicy> mapFromJson(dynamic json) {
    final map = <String, UploadPolicy>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UploadPolicy.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UploadPolicy-objects as value to a dart map
  static Map<String, List<UploadPolicy>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UploadPolicy>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UploadPolicy.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'image_extensions',
    'video_extensions',
    'max_bytes',
  };
}

