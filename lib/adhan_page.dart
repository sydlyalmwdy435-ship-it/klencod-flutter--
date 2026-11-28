
import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'prayer_service.dart';
import 'location_service.dart';
import 'prayer_settings.dart';

class AdhanPage extends StatefulWidget {
  const AdhanPage({super.key});

  @override
  State<AdhanPage> createState() => _AdhanPageState();
}

class _AdhanPageState extends State<AdhanPage> {
  PrayerSchedule? schedule;
  List<PrayerSettings> settings = [];
  bool loading = false;
  String message = 'حدد موقعك لحساب مواقيت الصلاة';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final saved = await PrayerSettingsManager.loadSettings();

    if (!mounted) return;

    setState(() {
      settings = saved;
    });
  }

  Future<void> _calculatePrayers() async {
    setState(() {
      loading = true;
      message = 'جارٍ تحديد الموقع وحساب المواقيت...';
    });

    try {
      final position = await LocationService.getCurrentLocation();

      final result = PrayerService.calculate(
        latitude: position.latitude,
        longitude: position.longitude,
      );

      if (!mounted) return;

      setState(() {
        schedule = result;
        message = 'تم حساب مواقيت الصلاة لموقعك';
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        message = 'تعذر حساب المواقيت: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> _saveSettings() async {
    await PrayerSettingsManager.saveSettings(settings);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم حفظ إعدادات الصلاة'),
      ),
    );
  }

  String _formatTime(DateTime? time) {
    if (time == null) return '--:--';

    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final prayerTimes = schedule?.toDateTimeMap() ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text('الأذان والإقامة'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.mosque,
                  color: AppTheme.gold,
                  size: 42,
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.ivory,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: loading ? null : _calculatePrayers,
                  icon: const Icon(Icons.my_location),
                  label: Text(
                    loading ? 'جارٍ الحساب...' : 'تحديد موقعي وحساب الصلاة',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'مواقيت الصلاة',
            style: TextStyle(
              color: AppTheme.gold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...['الفجر', 'الظهر', 'العصر', 'المغرب', 'العشاء']
              .map((name) {
            return Card(
              child: ListTile(
                leading: const Icon(
                  Icons.access_time,
                  color: AppTheme.gold,
                ),
                title: Text(name),
                trailing: Text(
                  _formatTime(prayerTimes[name]),
                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),
          const Text(
            'إعدادات الأذان والإقامة',
            style: TextStyle(
              color: AppTheme.gold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...settings.map((item) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text('أذان ${item.prayerName}'),
                      value: item.adhanEnabled,
                      activeColor: AppTheme.gold,
                      onChanged: (value) {
                        setState(() {
                          item.adhanEnabled = value;
                        });
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الإقامة بعد ${item.iqamaMinutes} دقيقة'),
                        DropdownButton<int>(
                          value: item.iqamaMinutes,
                          dropdownColor: AppTheme.cardColor,
                          items: List.generate(12, (index) {
                            final minutes = (index + 1) * 5;

                            return DropdownMenuItem(
                              value: minutes,
                              child: Text('$minutes دقيقة'),
                            );
                          }),
                          onChanged: (value) {
                            if (value == null) return;

                            setState(() {
                              item.iqamaMinutes = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _saveSettings,
            icon: const Icon(Icons.save),
            label: const Text('حفظ إعدادات الصلاة'),
          ),
        ],
      ),
    );
  }
}