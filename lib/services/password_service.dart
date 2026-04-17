import 'package:hive/hive.dart';
import '../models/password_model.dart';

class PasswordService {
  final Box<PasswordModel> box = Hive.box('passwordBox');

  List<PasswordModel> getAllPasswords() {
    return box.values.toList();
  }

  void addPassword(PasswordModel data) {
    box.put(data.id, data);
  }

  void deletePassword(String key) {
    box.delete(key);
  }

  void updatePassword(String key, PasswordModel data) {
    box.put(key, data);
  }
}
