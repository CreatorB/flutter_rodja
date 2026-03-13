import 'package:flutter/services.dart';

class NativeRadioService {
  static const MethodChannel _channel = MethodChannel('com.example.rodja/radio');

  Future<void> playFmRadio(String frequency) async {
    try {
      await _channel.invokeMethod('playFmRadio', {'frequency': frequency});
    } on PlatformException catch (e) {
      throw Exception(e.message ?? 'Gagal memutar Radio FM');
    }
  }
}
