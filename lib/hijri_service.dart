
class HijriService {
  static const List<String> hijriMonths = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  // فرق الأيام حسب التقويم المحلي
  static int adjustmentDays = 0;

  static String getCurrentDate() {
    return getDate(DateTime.now());
  }

  static String getDate(DateTime date) {
    final adjustedDate = date.add(
      Duration(days: adjustmentDays),
    );

    final hijriDate = _convertToHijri(adjustedDate);

    return '${hijriDate['day']} '
        '${hijriMonths[hijriDate['month']! - 1]} '
        '${hijriDate['year']} هـ';
  }

  static void setAdjustment(int days) {
    if (days < -2 || days > 2) {
      throw ArgumentError('فرق الأيام يجب أن يكون بين -2 و2');
    }

    adjustmentDays = days;
  }

  static Map<String, int> _convertToHijri(DateTime date) {
    final jd = _gregorianToJulian(
      date.year,
      date.month,
      date.day,
    );

    final l = jd - 1948440 + 10632;
    final n = ((l - 1) / 10631).floor();
    final l2 = l - 10631 * n + 354;

    final j = ((10985 - l2) / 5316).floor() *
            ((50 * l2) / 17719).floor() +
        ((l2 / 5670).floor()) *
            ((43 * l2) / 15238).floor();

    final l3 = l2 -
        ((30 - j) / 15).floor() *
            ((17719 * j) / 50).floor() -
        (j / 16).floor() *
            ((15238 * j) / 43).floor() +
        29;

    final month = ((24 * l3) / 709).floor();
    final day = l3 - ((709 * month) / 24).floor();
    final year = 30 * n + j - 30;

    return {
      'day': day,
      'month': month,
      'year': year,
    };
  }

  static int _gregorianToJulian(
    int year,
    int month,
    int day,
  ) {
    final a = ((14 - month) / 12).floor();
    final y = year + 4800 - a;
    final m = month + 12 * a - 3;

    return day +
        ((153 * m + 2) / 5).floor() +
        365 * y +
        (y / 4).floor() -
        (y / 100).floor() +
        (y / 400).floor() -
        32045;
  }
}