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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("All fields required")));
      return;
    }

    final updatedPassword = PasswordModel(
      id: widget.password.id,
      site: siteController.text,
      username: userController.text,
      password: passController.text,
    );

    passwordService.updatePassword(widget.password.id, updatedPassword);

    Navigator.pop(context);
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
      appBar: AppBar(
        title: const Text(
          "Edit Password",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),

            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                 
                  TextField(
                    controller: siteController,
                    decoration: InputDecoration(
                      labelText: "Website",
                      prefixIcon: const Icon(Icons.language),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  
                  TextField(
                    controller: userController,
                    decoration: InputDecoration(
                      labelText: "Username",
                      prefixIcon: const Icon(Icons.person),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  
                  TextField(
                    controller: passController,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: const Icon(Icons.lock),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                 
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: updateData,
                      icon: const Icon(Icons.save, color: Colors.lightBlue),
                      label: const Text(
                        "Update Password",
                        style: TextStyle(color: Colors.lightBlue),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
