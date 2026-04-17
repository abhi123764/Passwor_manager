import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:password_manager/screens/login.dart';
import 'package:password_manager/services/auth_service.dart';

import 'models/password_model.dart';
import 'services/secure_key.dart';
import 'screens/home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(PasswordModelAdapter());


  final secureKey = SecureKey();
  final key = await secureKey.getKey();

  await Hive.openBox<PasswordModel>(
    'passwordBox',
    encryptionCipher: HiveAesCipher(key),
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> checkLogin() async {
    final auth = AuthService();
    return await auth.isLoggedIn();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: checkLogin(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: snapshot.data! ? HomePage() : LoginPage(),
        );
      },
    );
  }
}