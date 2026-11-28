
import 'dart:math';

class QiblaService {
  static const double kaabaLatitude = 21.4225;
  static const double kaabaLongitude = 39.8262;

  static double calculateDirection({
    required double userLatitude,
    required double userLongitude,
  }) {
    if (userLatitude < -90 || userLatitude > 90) {
      throw ArgumentError('خط العرض غير صحيح');
    }

    if (userLongitude < -180 || userLongitude > 180) {
      throw ArgumentError('خط الطول غير صحيح');
    }

    final lat1 = _toRadians(userLatitude);
    final lat2 = _toRadians(kaabaLatitude);

    final longitudeDifference = _toRadians(
      kaabaLongitude - userLongitude,
    );

    final y = sin(longitudeDifference);

    final x = cos(lat1) * tan(lat2) -
        sin(lat1) * cos(longitudeDifference);

    final bearing = atan2(y, x);

    return (bearing * 180 / pi + 360) % 360;
  }

  static double _toRadians(double degrees) {
    return degrees * pi / 180;
  }
}