import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';

class MyFlashlight {
  static const MethodChannel _channel = MethodChannel('my_flashlight');

  static Future<void> toggleLight(bool isOn) async {
    if (!Platform.isAndroid) {
      throw PlatformException(
        code: 'UNSUPPORTED_PLATFORM',
        message: 'Цей плагін підтримує лише Android',
      );
    }

    try {
      await _channel.invokeMethod('toggleLight', {'isOn': isOn});
    } on PlatformException catch (e) {
      throw '${e.message}';
    }
  }
}