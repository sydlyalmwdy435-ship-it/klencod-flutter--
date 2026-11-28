
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'islamic_content.dart';

class AdhkarPage extends StatelessWidget {
  const AdhkarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الأذكار والأدعية'),
          bottom: const TabBar(
            indicatorColor: AppTheme.gold,
            labelColor: AppTheme.gold,
            unselectedLabelColor: AppTheme.ivory,
            tabs: [
              Tab(text: 'الصباح'),
              Tab(text: 'المساء'),
              Tab(text: 'الأدعية'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            AdhkarList(items: IslamicContent.morningAdhkar),
            AdhkarList(items: IslamicContent.eveningAdhkar),
            AdhkarList(items: IslamicContent.dailyDuas),
          ],
        ),
      ),
    );
  }
}

class AdhkarList extends StatelessWidget {
  final List<Map<String, String>> items;

  const AdhkarList({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  item['title'] ?? '',
                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item['text'] ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.ivory,
                    fontSize: 19,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}