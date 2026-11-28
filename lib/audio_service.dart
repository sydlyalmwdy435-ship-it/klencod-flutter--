
import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();

  static bool _isDisposed = false;

  static Future<void> playAdhan(String audioPath) async {
    if (_isDisposed) {
      throw StateError('مشغل الصوت تم إغلاقه');
    }

    if (audioPath.trim().isEmpty) {
      throw ArgumentError('مسار ملف الصوت فارغ');
    }

    await _player.stop();

    await _player.play(
      AssetSource(audioPath),
    );
  }

  static Future<void> pauseAdhan() async {
    if (_isDisposed) return;
    await _player.pause();
  }

  static Future<void> stopAdhan() async {
    if (_isDisposed) return;
    await _player.stop();
  }

  static Future<void> dispose() async {
    if (_isDisposed) return;

    await _player.dispose();
    _isDisposed = true;
  }
}