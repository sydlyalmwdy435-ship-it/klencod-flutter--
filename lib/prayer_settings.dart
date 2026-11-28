
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PrayerSettings {
  final String prayerName;
  bool adhanEnabled;
  int iqamaMinutes;

  PrayerSettings({
    required this.prayerName,
    this.adhanEnabled = true,
    this.iqamaMinutes = 15,
  });

  Map<String, dynamic> toMap() {
    return {
      'prayerName': prayerName,
      'adhanEnabled': adhanEnabled,
      'iqamaMinutes': iqamaMinutes,
    };
  }

  factory PrayerSettings.fromMap(Map<String, dynamic> map) {
    return PrayerSettings(
      prayerName: map['prayerName'] as String,
      adhanEnabled: map['adhanEnabled'] as bool? ?? true,
      iqamaMinutes: map['iqamaMinutes'] as int? ?? 15,
    );
  }
}

class PrayerSettingsManager {
  static const String _storageKey = 'prayer_settings';

  static List<PrayerSettings> createDefaultSettings() {
    return [
      PrayerSettings(prayerName: 'الفجر', iqamaMinutes: 20),
      PrayerSettings(prayerName: 'الظهر', iqamaMinutes: 15),
      PrayerSettings(prayerName: 'العصر', iqamaMinutes: 15),
      PrayerSettings(prayerName: 'المغرب', iqamaMinutes: 10),
      PrayerSettings(prayerName: 'العشاء', iqamaMinutes: 15),
    ];
  }

  static Future<void> saveSettings(
    List<PrayerSettings> settings,
  ) async {
    final preferences = await SharedPreferences.getInstance();

    final data = settings.map((item) => item.toMap()).toList();

    await preferences.setString(
      _storageKey,
      jsonEncode(data),
    );
  }

  static Future<List<PrayerSettings>> loadSettings() async {
    final preferences = await SharedPreferences.getInstance();

    final savedData = preferences.getString(_storageKey);

    if (savedData == null) {
      return createDefaultSettings();
    }

    try {
      final decoded = jsonDecode(savedData) as List;

      return decoded
          .map(
            (item) => PrayerSettings.fromMap(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList();
    } catch (_) {
      return createDefaultSettings();
    }
  }

  static Future<void> resetSettings() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_storageKey);
  }
}