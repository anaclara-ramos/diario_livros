import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('Plataforma não suportada.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBPgMUeo8Pm_nP9aiRBvi43ehMQBHMUEEs',
    appId: '1:634014522915:web:40f1673d84d06a00ce9b96',
    messagingSenderId: '634014522915',
    projectId: 'diario-livros',
    authDomain: 'diario-livros.firebaseapp.com',
    storageBucket: 'diario-livros.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBPgMUeo8Pm_nP9aiRBvi43ehMQBHMUEEs',
    appId: '1:634014522915:android:b4b2e659ffae20bfce9b96',
    messagingSenderId: '634014522915',
    projectId: 'diario-livros',
    storageBucket: 'diario-livros.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBPgMUeo8Pm_nP9aiRBvi43ehMQBHMUEEs',
    appId: '1:634014522915:ios:0000000000000000000000',
    messagingSenderId: '634014522915',
    projectId: 'diario-livros',
    storageBucket: 'diario-livros.firebasestorage.app',
    iosClientId: '634014522915-clieeeente.apps.googleusercontent.com',
    iosBundleId: 'com.example.diarioLivros',
  );
}
