// Gerado por flutterfire configure — não editar manualmente.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError('Linux não suportado.');
      default:
        throw UnsupportedError('Plataforma não suportada.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAW_3iIKn8PR_biekcP-k6VeCf1muGjNp4',
    appId: '1:350195883905:web:e0b87ad066a378c7aed280',
    messagingSenderId: '350195883905',
    projectId: 'centraloja-a96f8',
    authDomain: 'centraloja-a96f8.firebaseapp.com',
    storageBucket: 'centraloja-a96f8.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCvLjMSfrf3YKBtXbW5NCn4KdVI0VyncLU',
    appId: '1:350195883905:android:f9af4ad81a6f8995aed280',
    messagingSenderId: '350195883905',
    projectId: 'centraloja-a96f8',
    storageBucket: 'centraloja-a96f8.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAak40dIeQs48GOS8uaZ6lBGgIOscxpIWM',
    appId: '1:350195883905:ios:bb0038dd4634be68aed280',
    messagingSenderId: '350195883905',
    projectId: 'centraloja-a96f8',
    storageBucket: 'centraloja-a96f8.firebasestorage.app',
    iosBundleId: 'com.example.centraloja',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAak40dIeQs48GOS8uaZ6lBGgIOscxpIWM',
    appId: '1:350195883905:ios:bb0038dd4634be68aed280',
    messagingSenderId: '350195883905',
    projectId: 'centraloja-a96f8',
    storageBucket: 'centraloja-a96f8.firebasestorage.app',
    iosBundleId: 'com.example.centraloja',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAW_3iIKn8PR_biekcP-k6VeCf1muGjNp4',
    appId: '1:350195883905:web:1e32cf340049f0f1aed280',
    messagingSenderId: '350195883905',
    projectId: 'centraloja-a96f8',
    authDomain: 'centraloja-a96f8.firebaseapp.com',
    storageBucket: 'centraloja-a96f8.firebasestorage.app',
  );

}