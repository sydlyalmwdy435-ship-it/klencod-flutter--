
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'notification_service.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool notificationsEnabled = true;
  bool morningEnabled = true;
  bool eveningEnabled = true;
  bool duasEnabled = true;
  bool hadithEnabled = true;

  TimeOfDay morningTime = const TimeOfDay(hour: 7, minute: 0);
  TimeOfDay eveningTime = const TimeOfDay(hour: 17, minute: 0);

  bool saving = false;

  Future<void> chooseTime(bool morning) async {
    final selected = await showTimePicker(
      context: context,
      initialTime: morning ? morningTime : eveningTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppTheme.gold,
              surface: AppTheme.cardColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selected != null) {
      setState(() {
        if (morning) {
          morningTime = selected;
        } else {
          eveningTime = selected;
        }
      });
    }
  }

  Future<void> saveSettings() async {
    setState(() => saving = true);

    try {
      await NotificationService.cancelAll();

      if (notificationsEnabled) {
        if (morningEnabled) {
          await NotificationService.scheduleDaily(
            id: 101,
            title: 'أذكار الصباح',
            body: 'ابدأ يومك بذكر الله.',
            hour: morningTime.hour,
            minute: morningTime.minute,
          );
        }

        if (eveningEnabled) {
          await NotificationService.scheduleDaily(
            id: 102,
            title: 'أذكار المساء',
            body: 'لا تنس أذكار المساء.',
            hour: eveningTime.hour,
            minute: eveningTime.minute,
          );
        }

        if (duasEnabled) {
          await NotificationService.scheduleDaily(
            id: 103,
            title: 'تذكير بالدعاء',
            body: 'خصص وقتًا للدعاء وذكر الله.',
            hour: 12,
            minute: 0,
          );
        }

        if (hadithEnabled) {
          await NotificationService.scheduleDaily(
            id: 104,
            title: 'معلومة إسلامية',
            body: 'خصص وقتًا لقراءة حديث نبوي والتثبت من مصدره.',
            hour: 20,
            minute: 0,
          );
        }
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم حفظ إعدادات الإشعارات'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تعذر حفظ الإعدادات: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  Widget settingSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      color: AppTheme.cardColor,
      child: SwitchListTile(
        activeColor: AppTheme.gold,
        title: Text(
          title,
          style: const TextStyle(
            color: AppTheme.ivory,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70),
        ),
        value: value,
        onChanged: notificationsEnabled ? onChanged : null,
      ),
    );
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشعارات الإسلامية'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          const Icon(
            Icons.notifications_active,
            color: AppTheme.gold,
            size: 65,
          ),
          const SizedBox(height: 12),
          const Text(
            'اجعل يومك عامرًا بذكر الله',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.gold,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Card(
            color: AppTheme.cardColor,
            child: SwitchListTile(
              activeColor: AppTheme.gold,
              title: const Text(
                'تفعيل الإشعارات',
                style: TextStyle(
                  color: AppTheme.ivory,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'تشغيل أو إيقاف جميع التذكيرات',
                style: TextStyle(color: Colors.white70),
              ),
              value: notificationsEnabled,
              onChanged: (value) {
                setState(() => notificationsEnabled = value);
              },
            ),
          ),
          const SizedBox(height: 12),
          settingSwitch(
            title: 'أذكار الصباح',
            subtitle: 'تذكير يومي بأذكار الصباح',
            value: morningEnabled,
            onChanged: (value) {
              setState(() => morningEnabled = value);
            },
          ),
          if (notificationsEnabled && morningEnabled)
            ListTile(
              title: const Text(
                'وقت أذكار الصباح',
                style: TextStyle(color: AppTheme.ivory),
              ),
              subtitle: Text(
                formatTime(morningTime),
                style: const TextStyle(color: AppTheme.gold),
              ),
              trailing: const Icon(
                Icons.access_time,
                color: AppTheme.gold,
              ),
              onTap: () => chooseTime(true),
            ),
          settingSwitch(
            title: 'أذكار المساء',
            subtitle: 'تذكير يومي بأذكار المساء',
            value: eveningEnabled,
            onChanged: (value) {
              setState(() => eveningEnabled = value);
            },
          ),
          if (notificationsEnabled && eveningEnabled)
            ListTile(
              title: const Text(
                'وقت أذكار المساء',
                style: TextStyle(color: AppTheme.ivory),
              ),
              subtitle: Text(
                formatTime(eveningTime),
                style: const TextStyle(color: AppTheme.gold),
              ),
              trailing: const Icon(
                Icons.access_time,
                color: AppTheme.gold,
              ),
              onTap: () => chooseTime(false),
            ),
          settingSwitch(
            title: 'الأدعية',
            subtitle: 'تذكير يومي بالدعاء',
            value: duasEnabled,
            onChanged: (value) {
              setState(() => duasEnabled = value);
            },
          ),
          settingSwitch(
            title: 'الأحاديث والمعلومات',
            subtitle: 'تذكير بقراءة حديث أو معلومة إسلامية',
            value: hadithEnabled,
            onChanged: (value) {
              setState(() => hadithEnabled = value);
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: saving ? null : saveSettings,
            icon: const Icon(Icons.save),
            label: Text(
              saving ? 'جارٍ الحفظ...' : 'حفظ إعدادات الإشعارات',
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'ملاحظة: قد يتطلب وصول الإشعارات السماح بها من إعدادات الهاتف. وقد تختلف مواعيد وصولها حسب قيود النظام والبطارية.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}