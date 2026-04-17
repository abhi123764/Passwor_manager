import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  final _storage = FlutterSecureStorage();

  Future<void> login(String password) async {
    if (password == "1234") {
      await _storage.write(key: "token", value: "logged_in");
    } else {
      throw Exception("Wrong Password");
    }
  }

  Future<bool> isLoggedIn() async {
    String? token = await _storage.read(key: "token");
    return token != null;
  }

  Future<void> logout() async {
    await _storage.delete(key: "token");
  }
}