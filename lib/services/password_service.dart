import 'package:hive/hive.dart';
import '../models/password_model.dart';

class PasswordService {
  final Box<PasswordModel> box = Hive.box('passwordBox');

  List<PasswordModel> getAllPasswords() {
    return box.values.toList();
  }

  void addPassword(PasswordModel data) {
    box.add(data);
  }

  void deletePassword(int index) {
    box.deleteAt(index);
  }

  void updatePassword(int index, PasswordModel data) {
    box.putAt(index, data);
  }
}
