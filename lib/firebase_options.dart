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
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAJ7kpdPdBE713z7hN8ZO0MMV2TpKRAStE',
    appId: '1:855682221263:web:df53775cb5e4f1714e63ba',
    messagingSenderId: '855682221263',
    projectId: 'mytaskmanagerlabtest',
    authDomain: 'mytaskmanagerlabtest.firebaseapp.com',
    storageBucket: 'mytaskmanagerlabtest.firebasestorage.app',
    measurementId: 'G-0NE63JBJ89',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCF25zTJcHqvQ-0vhebmq-B9nta1f1cj8Y',
    appId: '1:855682221263:android:ec1f3fdedc5502a64e63ba',
    messagingSenderId: '855682221263',
    projectId: 'mytaskmanagerlabtest',
    storageBucket: 'mytaskmanagerlabtest.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAUcazkDgkny36VrxKxognVGr4rWBPExnQ',
    appId: '1:855682221263:ios:7c2695e51768c0aa4e63ba',
    messagingSenderId: '855682221263',
    projectId: 'mytaskmanagerlabtest',
    storageBucket: 'mytaskmanagerlabtest.firebasestorage.app',
    iosBundleId: 'com.example.myTaskManager',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAUcazkDgkny36VrxKxognVGr4rWBPExnQ',
    appId: '1:855682221263:ios:7c2695e51768c0aa4e63ba',
    messagingSenderId: '855682221263',
    projectId: 'mytaskmanagerlabtest',
    storageBucket: 'mytaskmanagerlabtest.firebasestorage.app',
    iosBundleId: 'com.example.myTaskManager',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAJ7kpdPdBE713z7hN8ZO0MMV2TpKRAStE',
    appId: '1:855682221263:web:ff2215b60c546f874e63ba',
    messagingSenderId: '855682221263',
    projectId: 'mytaskmanagerlabtest',
    authDomain: 'mytaskmanagerlabtest.firebaseapp.com',
    storageBucket: 'mytaskmanagerlabtest.firebasestorage.app',
    measurementId: 'G-8MQQ9TJS29',
  );
  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyDUMMY-LINUX-API-KEY',
    appId: '1:000000000000:linux:dummylinuxapp',
    messagingSenderId: '000000000000',
    projectId: 'my-task-manager-lab',
    authDomain: 'my-task-manager-lab.firebaseapp.com',
    storageBucket: 'my-task-manager-lab.firebasestorage.app',
  );
}
