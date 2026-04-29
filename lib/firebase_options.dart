import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return const FirebaseOptions(
        apiKey: "AIzaSyAPfcymIwX0bQXnjfdrjrYdM9Q8ddGUNag",
        appId: "1:565287493087:web:60cb0fc023a8fe8dca786a",
        messagingSenderId: "565287493087",
        projectId: "jm2026-4a-965a5",
        databaseURL: "https://jm2026-4a-965a5-default-rtdb.asia-southeast1.firebasedatabase.app",
        storageBucket: "jm2026-4a-965a5.firebasestorage.app",
      );
    }

    throw UnsupportedError("DefaultFirebaseOptions not configured for this platform.");
  }
}