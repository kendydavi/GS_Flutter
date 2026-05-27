// CONFIGURAÇÃO FIREBASE
// Para gerar este arquivo automaticamente:
// 1. Acesse https://console.firebase.google.com e crie um projeto
// 2. Adicione um app Android (package: com.fiap.gs_flutter) e iOS (bundle: com.fiap.gsFlutter)
// 3. Instale o FlutterFire CLI: dart pub global activate flutterfire_cli
// 4. Execute na raiz do projeto: flutterfire configure
// 5. O arquivo será gerado automaticamente com as configurações corretas
//
// TODO: Substitua as strings abaixo com os valores do seu projeto Firebase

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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions não configurado para esta plataforma.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'SUA_API_KEY_ANDROID',
    appId: 'SEU_APP_ID_ANDROID',
    messagingSenderId: 'SEU_MESSAGING_SENDER_ID',
    projectId: 'SEU_PROJECT_ID',
    storageBucket: 'SEU_PROJECT_ID.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'SUA_API_KEY_IOS',
    appId: 'SEU_APP_ID_IOS',
    messagingSenderId: 'SEU_MESSAGING_SENDER_ID',
    projectId: 'SEU_PROJECT_ID',
    storageBucket: 'SEU_PROJECT_ID.firebasestorage.app',
    iosBundleId: 'com.fiap.gsFlutter',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'SUA_API_KEY_WEB',
    appId: 'SEU_APP_ID_WEB',
    messagingSenderId: 'SEU_MESSAGING_SENDER_ID',
    projectId: 'SEU_PROJECT_ID',
    storageBucket: 'SEU_PROJECT_ID.firebasestorage.app',
    authDomain: 'SEU_PROJECT_ID.firebaseapp.com',
  );
}
