import 'package:hive/hive.dart';

part 'password_model.g.dart';

@HiveType(typeId: 0)
class PasswordModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String site;

  @HiveField(2)
  String username;

  @HiveField(3)
  String password;

  PasswordModel({
    required this.id,
    required this.site,
    required this.username,
    required this.password,
  });
}
