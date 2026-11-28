
import 'package:adhan/adhan.dart';

class PrayerSchedule {
  final DateTime fajr;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  const PrayerSchedule({
    required this.fajr,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  Map<String, DateTime> toDateTimeMap() {
    return {
      'الفجر': fajr,
      'الظهر': dhuhr,
      'العصر': asr,
      'المغرب': maghrib,
      'العشاء': isha,
    };
  }

  Map<String, String> toFormattedMap() {
    return {
      'الفجر': _format(fajr),
      'الظهر': _format(dhuhr),
      'العصر': _format(asr),
      'المغرب': _format(maghrib),
      'العشاء': _format(isha),
    };
  }

  static String _format(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  DateTime? getNextPrayer([DateTime? currentTime]) {
    final now = currentTime ?? DateTime.now();

    final prayers = [
      fajr,
      dhuhr,
      asr,
      maghrib,
      isha,
    ];

    for (final prayer in prayers) {
      if (prayer.isAfter(now)) {
        return prayer;
      }
    }

    return fajr.add(const Duration(days: 1));
  }

  Duration getTimeUntilNextPrayer([DateTime? currentTime]) {
    final now = currentTime ?? DateTime.now();
    final nextPrayer = getNextPrayer(now)!;

    return nextPrayer.difference(now);
  }
}

class PrayerService {
  static PrayerSchedule calculate({
    required double latitude,
    required double longitude,
    DateTime? date,
    CalculationMethod method = CalculationMethod.muslim_world_league,
    Madhab madhab = Madhab.shafi,
  }) {
    if (latitude < -90 || latitude > 90) {
      throw ArgumentError('خط العرض غير صحيح');
    }

    if (longitude < -180 || longitude > 180) {
      throw ArgumentError('خط الطول غير صحيح');
    }

    final selectedDate = date ?? DateTime.now();

    final coordinates = Coordinates(
      latitude,
      longitude,
    );

    final parameters = method.getParameters();
    parameters.madhab = madhab;

    final prayerTimes = PrayerTimes(
      coordinates,
      DateComponents.from(selectedDate),
      parameters,
    );

    return PrayerSchedule(
      fajr: prayerTimes.fajr,
      dhuhr: prayerTimes.dhuhr,
      asr: prayerTimes.asr,
      maghrib: prayerTimes.maghrib,
      isha: prayerTimes.isha,
    );
  }
}