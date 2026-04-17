import 'package:flutter/material.dart';
import '../models/password_model.dart';
import '../services/password_service.dart';

class EditPage extends StatefulWidget {
  final PasswordModel password;

  const EditPage({super.key, required this.password});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final passwordService = PasswordService();

  late TextEditingController siteController;
  late TextEditingController userController;
  late TextEditingController passController;

  @override
  void initState() {
    super.initState();
    siteController = TextEditingController(text: widget.password.site);
    userController = TextEditingController(text: widget.password.username);
    passController = TextEditingController(text: widget.password.password);
  }

  void updateData() {
    if (siteController.text.isEmpty ||
        userController.text.isEmpty ||
        passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("All fields required")),
      );
      return;
    }

    final updatedPassword = PasswordModel(
      id: widget.password.id, 
      site: siteController.text,
      username: userController.text,
      password: passController.text,
    );

     passwordService.updatePassword(
      widget.password.id,
      updatedPassword,
    );

    Navigator.pop(context); // back to home
  }

   @override
  void dispose() {
    siteController.dispose();
    userController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Password")),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: siteController,
              decoration: InputDecoration(
                labelText: "Website",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: userController,
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: passController,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: updateData,
                child: Text("Update"),
              ),
            )
          ],
        ),
      ),
    );
  }
}