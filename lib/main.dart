
import 'dart:async';
import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'app_info.dart';
import 'notification_service.dart';
import 'widget_service.dart';

import 'adhan_page.dart';
import 'quran_page.dart';
import 'adhkar_page.dart';
import 'hadith_page.dart';
import 'qibla_page.dart';
import 'hijri_page.dart';
import 'quiz_page.dart';
import 'stories_page.dart';
import 'notifications_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  runApp(const MuslimApp());
}

class MuslimApp extends StatelessWidget {
  const MuslimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppInfo.name,
      theme: AppTheme.theme,
      locale: const Locale('ar'),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox(),
        );
      },
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? clockTimer;

  String get currentTime {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  void initState() {
    super.initState();

    _updateWidget();

    clockTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) {
        if (mounted) {
          setState(() {});
          _updateWidget();
        }
      },
    );
  }

  @override
  void dispose() {
    clockTimer?.cancel();
    super.dispose();
  }

  Future<void> _updateWidget() async {
    try {
      await WidgetService.updateWidget(
        clock: currentTime,
        date: DateTime.now().toString().split(' ')[0],
        location: 'لم يتم تحديد الموقع',
        nextPrayer: 'سيتم تحديدها بعد حساب المواقيت',
        prayerTimes: 'الفجر | الظهر | العصر | المغرب | العشاء',
        dhikr: 'سبحان الله',
      );
    } catch (_) {
      // لا يؤثر غياب الويدجت على تشغيل التطبيق.
    }
  }

  void openSection(String page) {
    Widget destination;

    switch (page) {
      case 'adhan':
        destination = AdhanPage();
        break;
      case 'quran':
        destination = QuranPage();
        break;
      case 'adhkar':
        destination = AdhkarPage();
        break;
      case 'hadith':
        destination = HadithPage();
        break;
      case 'qibla':
        destination = QiblaPage();
        break;
      case 'hijri':
        destination = HijriPage();
        break;
      case 'quiz':
        destination = QuizPage();
        break;
      case 'stories':
        destination = StoriesPage();
        break;
      case 'notifications':
        destination = NotificationsPage();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => destination,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'للمسلم',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 20),
              _buildSectionTitle('أقسام التطبيق'),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  _SectionCard(
                    title: 'الأذان والإقامة',
                    icon: Icons.access_time,
                    onTap: () => openSection('adhan'),
                  ),
                  _SectionCard(
                    title: 'القرآن الكريم',
                    icon: Icons.menu_book,
                    onTap: () => openSection('quran'),
                  ),
                  _SectionCard(
                    title: 'الأذكار والأدعية',
                    icon: Icons.favorite,
                    onTap: () => openSection('adhkar'),
                  ),
                  _SectionCard(
                    title: 'الأحاديث النبوية',
                    icon: Icons.auto_stories,
                    onTap: () => openSection('hadith'),
                  ),
                  _SectionCard(
                    title: 'القبلة',
                    icon: Icons.explore,
                    onTap: () => openSection('qibla'),
                  ),
                  _SectionCard(
                    title: 'التقويم الهجري',
                    icon: Icons.calendar_month,
                    onTap: () => openSection('hijri'),
                  ),
                  _SectionCard(
                    title: 'الاختبارات الإسلامية',
                    icon: Icons.quiz,
                    onTap: () => openSection('quiz'),
                  ),
                  _SectionCard(
                    title: 'قصص الأنبياء والسيرة',
                    icon: Icons.history_edu,
                    onTap: () => openSection('stories'),
                  ),
                  _SectionCard(
                    title: 'الإشعارات الإسلامية',
                    icon: Icons.notifications_active,
                    onTap: () => openSection('notifications'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'اللهم صل وسلم على نبينا محمد ﷺ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.gold,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.gold.withOpacity(0.5),
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.mosque,
            color: AppTheme.gold,
            size: 42,
          ),
          const SizedBox(height: 12),
          const Text(
            'أهلاً بك في تطبيق للمسلم',
            style: TextStyle(
              color: AppTheme.ivory,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            currentTime,
            style: const TextStyle(
              color: AppTheme.gold,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            DateTime.now().toString().split(' ')[0],
            style: const TextStyle(
              color: AppTheme.ivory,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.gold,
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppTheme.gold.withOpacity(0.35),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: AppTheme.gold,
              size: 34,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.ivory,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(
              Icons.notifications_active,
              color: AppTheme.gold,
            ),
            title: const Text(
              'إعدادات الإشعارات',
              style: TextStyle(color: AppTheme.ivory),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.gold,
              size: 16,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NotificationsPage(),
                ),
              );
            },
          ),
          const Divider(color: AppTheme.gold),
          ListTile(
            leading: const Icon(
              Icons.info_outline,
              color: AppTheme.gold,
            ),
            title: const Text(
              'عن التطبيق',
              style: TextStyle(color: AppTheme.ivory),
            ),
            subtitle: Text(
              AppInfo.name,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}