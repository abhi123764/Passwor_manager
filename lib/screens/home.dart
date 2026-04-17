import 'package:flutter/material.dart';
import 'package:password_manager/screens/login.dart';
import 'package:password_manager/screens/password_list.dart';
import '../models/password_model.dart';
import '../services/password_service.dart';
import '../services/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final passwordService = PasswordService();
  final authService = AuthService();

  final siteController = TextEditingController();
  final userController = TextEditingController();
  final passController = TextEditingController();

  void addPassword() {
    if (siteController.text.isEmpty ||
        userController.text.isEmpty ||
        passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(
            child: Text(
              "All fields are required",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final newPassword = PasswordModel(
      id: DateTime.now().toString(),
      site: siteController.text,
      username: userController.text,
      password: passController.text,
    );

    passwordService.addPassword(newPassword);

    siteController.clear();
    userController.clear();
    passController.clear();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PasswordListPage()),
    );
  }

  void logout() async {
    await authService.logout();
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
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
        title: Text(
          "Add Password",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
        actions: [
          
          IconButton(
            icon: Icon(Icons.list, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PasswordListPage()),
              );
            },
          ),

          IconButton(
            onPressed: logout,
            icon: Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 5),
              ],
            ),
            child: Column(
              children: [
                TextField(
                  controller: siteController,
                  decoration: InputDecoration(
                    labelText: "Enter Website",
                    prefixIcon: Icon(Icons.language),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 10),

                TextField(
                  controller: userController,
                  decoration: InputDecoration(
                    labelText: "Enter Username",
                    prefixIcon: Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 10),

                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Enter Password",
                    prefixIcon: Icon(Icons.lock),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: addPassword,
                    icon: Icon(Icons.add, color: Colors.lightBlue),
                    label: Text(
                      "Save Details",
                      style: TextStyle(color: Colors.lightBlue),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
