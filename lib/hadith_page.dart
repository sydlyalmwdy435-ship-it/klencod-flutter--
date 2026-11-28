
import 'package:flutter/material.dart';
import 'app_theme.dart';

class HadithPage extends StatelessWidget {
  const HadithPage({super.key});

  static const List<Map<String, String>> hadiths = [
    {
      'text': 'إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى.',
      'source': 'صحيح البخاري وصحيح مسلم',
    },
    {
      'text': 'الدين النصيحة.',
      'source': 'صحيح مسلم',
    },
    {
      'text': 'من كان يؤمن بالله واليوم الآخر فليقل خيرًا أو ليصمت.',
      'source': 'صحيح البخاري وصحيح مسلم',
    },
    {
      'text': 'لا يؤمن أحدكم حتى يحب لأخيه ما يحب لنفسه.',
      'source': 'صحيح البخاري وصحيح مسلم',
    },
    {
      'text': 'الكلمة الطيبة صدقة.',
      'source': 'صحيح البخاري وصحيح مسلم',
    },
    {
      'text': 'يسروا ولا تعسروا، وبشروا ولا تنفروا.',
      'source': 'صحيح البخاري وصحيح مسلم',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأحاديث النبوية')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: hadiths.length,
        itemBuilder: (context, index) {
          final hadith = hadiths[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'الحديث ${index + 1}',
                    style: const TextStyle(
                      color: AppTheme.gold,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    hadith['text']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppTheme.ivory,
                      fontSize: 19,
                      height: 1.8,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'المصدر: ${hadith['source']}',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      color: AppTheme.gold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}