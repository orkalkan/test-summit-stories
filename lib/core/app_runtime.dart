import 'package:flutter/foundation.dart';

class AppRuntime {
  static bool firebaseEnabled = false;

  static Future<void> initializeFirebase() async {}

  static bool get supportsInteractiveMap {
    if (kIsWeb) {
      return false;
    }
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => true,
      _ => false,
    };
  }

  static bool get isGuestMode => !firebaseEnabled;
}
