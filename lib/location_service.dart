
import 'package:geolocator/geolocator.dart';

class LocationService {
  // الحصول على الموقع الحالي
  static Future<Position> getCurrentLocation() async {
    final serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('خدمة الموقع غير مفعلة');
    }

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception('لم يتم السماح بالوصول إلى الموقع');
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'إذن الموقع مرفوض نهائياً. فعّله من إعدادات الهاتف.',
      );
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  // التحقق من إمكانية استخدام الموقع
  static Future<bool> hasLocationPermission() async {
    final permission = await Geolocator.checkPermission();

    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  // التحقق من تشغيل خدمة الموقع
  static Future<bool> isLocationEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  // قراءة الموقع الأخير المعروف
  static Future<Position?> getLastKnownLocation() async {
    return await Geolocator.getLastKnownPosition();
  }

  // إنشاء موقع يدوي
  static Map<String, double> createManualLocation({
    required double latitude,
    required double longitude,
  }) {
    if (latitude < -90 || latitude > 90) {
      throw ArgumentError('خط العرض غير صحيح');
    }

    if (longitude < -180 || longitude > 180) {
      throw ArgumentError('خط الطول غير صحيح');
    }

    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // فتح إعدادات الموقع عند الحاجة
  static Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  // فتح إعدادات أذونات التطبيق
  static Future<bool> openAppSettings() async {
    return await Geolocator.openAppSettings();
  }
}