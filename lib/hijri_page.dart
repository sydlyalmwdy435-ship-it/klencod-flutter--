
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'hijri_service.dart';

class HijriPage extends StatefulWidget {
  const HijriPage({super.key});

  @override
  State<HijriPage> createState() => _HijriPageState();
}

class _HijriPageState extends State<HijriPage> {
  int adjustment = 0;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final hijriDate = HijriService.getCurrentDate();

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقويم الهجري'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Icon(
              Icons.calendar_month,
              color: AppTheme.gold,
              size: 75,
            ),
            const SizedBox(height: 25),
            const Text(
              'تاريخ اليوم الهجري',
              style: TextStyle(
                color: AppTheme.ivory,
                fontSize: 19,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hijriDate,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.gold,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '${today.year}/${today.month}/${today.day} م',
              style: const TextStyle(
                color: AppTheme.ivory,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 35),
            const Text(
              'تعديل فرق الأيام حسب التقويم المحلي',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.ivory,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: adjustment > -2
                      ? () {
                          setState(() {
                            adjustment--;
                            HijriService.setAdjustment(adjustment);
                          });
                        }
                      : null,
                  icon: const Icon(
                    Icons.remove_circle,
                    color: AppTheme.gold,
                  ),
                ),
                Text(
                  '$adjustment يوم',
                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontSize: 20,
                  ),
                ),
                IconButton(
                  onPressed: adjustment < 2
                      ? () {
                          setState(() {
                            adjustment++;
                            HijriService.setAdjustment(adjustment);
                          });
                        }
                      : null,
                  icon: const Icon(
                    Icons.add_circle,
                    color: AppTheme.gold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'التاريخ الهجري هنا حسابي وقد يختلف عن التقويم المحلي '
              'حسب رؤية الهلال.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.ivory,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}