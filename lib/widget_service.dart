
import 'package:flutter/services.dart';

class WidgetService {
  static const MethodChannel _channel =
      MethodChannel('com.muslim.app/widget');

  static Future<void> updateWidget({
    required String clock,
    required String date,
    required String location,
    required String nextPrayer,
    required String prayerTimes,
    required String dhikr,
  }) async {
    await _channel.invokeMethod('updateWidget', {
      'clock': clock,
      'date': date,
      'location': location,
      'nextPrayer': nextPrayer,
      'prayerTimes': prayerTimes,
      'dhikr': dhikr,
    });
  }
}