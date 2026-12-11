
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/sample_data.dart';
import '../models/campus_section.dart';
import '../models/campus_location.dart';

class StorageService {
  static const String sectionsKey = 'campus_sections';
  static const String locationsKey = 'campus_locations';

  static Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    final sectionsJson = jsonEncode(
      SampleData.sections.map((section) => section.toJson()).toList(),
    );

    final locationsJson = jsonEncode(
      SampleData.locations.map((location) => location.toJson()).toList(),
    );

    await prefs.setString(sectionsKey, sectionsJson);
    await prefs.setString(locationsKey, locationsJson);
  }

  static Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    final sectionsJson = prefs.getString(sectionsKey);
    final locationsJson = prefs.getString(locationsKey);

    if (sectionsJson != null) {
      final List<dynamic> decoded = jsonDecode(sectionsJson);

      SampleData.sections
        ..clear()
        ..addAll(
          decoded.map(
            (item) => CampusSection.fromJson(
              Map<String, dynamic>.from(item),
            ),
          ),
        );
    }

    if (locationsJson != null) {
      final List<dynamic> decoded = jsonDecode(locationsJson);

      SampleData.locations
        ..clear()
        ..addAll(
          decoded.map(
            (item) => CampusLocation.fromJson(
              Map<String, dynamic>.from(item),
            ),
          ),
        );
    }
  }
}
