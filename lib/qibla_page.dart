
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'location_service.dart';
import 'qibla_service.dart';

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  double? direction;
  bool loading = false;
  String message = 'اضغط لتحديد اتجاه القبلة';

  Future<void> _calculateQibla() async {
    setState(() {
      loading = true;
      message = 'جارٍ تحديد موقعك...';
    });

    try {
      final position = await LocationService.getCurrentLocation();

      final result = QiblaService.calculateDirection(
        userLatitude: position.latitude,
        userLongitude: position.longitude,
      );

      if (!mounted) return;

      setState(() {
        direction = result;
        message = 'اتجاه القبلة بالنسبة للشمال';
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        message = 'تعذر تحديد الاتجاه: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اتجاه القبلة')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.explore,
                color: AppTheme.gold,
                size: 90,
              ),
              const SizedBox(height: 25),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.ivory,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 25),
              if (direction != null)
                Text(
                  '${direction!.toStringAsFixed(1)}°',
                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: loading ? null : _calculateQibla,
                icon: const Icon(Icons.my_location),
                label: Text(
                  loading ? 'جارٍ الحساب...' : 'تحديد اتجاه القبلة',
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'ملاحظة: القراءة محسوبة من موقعك بالنسبة إلى الشمال، '
                'وليست مؤشر بوصلة متحركًا.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.ivory,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}