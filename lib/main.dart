import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/password_model.dart';
import 'services/secure_key.dart';
import 'screens/home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(PasswordModelAdapter());

  // 🔐 Get encryption key
  final secureKey = SecureKey();
  final key = await secureKey.getKey();

  // 🔒 Open encrypted box
  await Hive.openBox<PasswordModel>(
    'passwordBox',
    encryptionCipher: HiveAesCipher(key),
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
