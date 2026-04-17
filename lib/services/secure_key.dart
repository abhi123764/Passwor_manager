import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';
import 'dart:convert';

class SecureKey {
  final storage = const FlutterSecureStorage();
  final String keyName = "hive_key";

  Future<List<int>> getKey() async {
    String? storedKey = await storage.read(key: keyName);

    if (storedKey == null) {
      final key = Hive.generateSecureKey();

      await storage.write(key: keyName, value: base64UrlEncode(key));

      return key;
    }

    return base64Url.decode(storedKey);
  }
}
