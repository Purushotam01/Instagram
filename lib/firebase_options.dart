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
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCDRjF7SI-i7W2KQQajPVoxB2ujN9STNcM',
    appId: '1:489729066654:web:4a5dbd4f2b44db0baa9d8f',
    messagingSenderId: '489729066654',
    projectId: 'instagram-bea9d',
    authDomain: 'instagram-bea9d.firebaseapp.com',
    storageBucket: 'instagram-bea9d.firebasestorage.app',
    measurementId: 'G-16ZE7J9WRJ',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDUH-ndke9ciaqjD0PyILaMq6mopelOYkc',
    appId: '1:489729066654:android:868eae6fe5d8c4f4aa9d8f',
    messagingSenderId: '489729066654',
    projectId: 'instagram-bea9d',
    storageBucket: 'instagram-bea9d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBFVgR_7hJgGDa1CAPRdjbcPl_p7vQbJZ8',
    appId: '1:489729066654:ios:dbae3a79e6fbb210aa9d8f',
    messagingSenderId: '489729066654',
    projectId: 'instagram-bea9d',
    storageBucket: 'instagram-bea9d.firebasestorage.app',
    iosBundleId: 'com.example.reel',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBFVgR_7hJgGDa1CAPRdjbcPl_p7vQbJZ8',
    appId: '1:489729066654:ios:dbae3a79e6fbb210aa9d8f',
    messagingSenderId: '489729066654',
    projectId: 'instagram-bea9d',
    storageBucket: 'instagram-bea9d.firebasestorage.app',
    iosBundleId: 'com.example.reel',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCDRjF7SI-i7W2KQQajPVoxB2ujN9STNcM',
    appId: '1:489729066654:web:00a58e42d714f3c7aa9d8f',
    messagingSenderId: '489729066654',
    projectId: 'instagram-bea9d',
    authDomain: 'instagram-bea9d.firebaseapp.com',
    storageBucket: 'instagram-bea9d.firebasestorage.app',
    measurementId: 'G-ER9M5R477S',
  );
}
