import 'dart:io' show Platform;
import 'package:flutter/services.dart';

class FlashlightPlugin {
  static const MethodChannel _channel = MethodChannel('flashlight_plugin');

  static Future<void> toggleLight() async {
    if (Platform.isAndroid) {
      try {
        await _channel.invokeMethod('toggleLight');
      } on PlatformException catch (e) {
        throw Exception('Не вдалося увімкнути ліхтарик: ${e.message}');
      }
    } else {
      throw UnsupportedError('UnsupportedPlatform');
    }
  }
}