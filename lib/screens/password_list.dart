import 'package:flutter/material.dart';
import 'package:password_manager/screens/edit.dart';
import '../services/password_service.dart';

class PasswordListPage extends StatefulWidget {
  const PasswordListPage({super.key});

  @override
  State<PasswordListPage> createState() => _PasswordListPageState();
}

class _PasswordListPageState extends State<PasswordListPage> {
  final passwordService = PasswordService();

  List<bool> visibilityList = [];

  void deletePassword(int index) {
    passwordService.deletePassword(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final data = passwordService.getAllPasswords();

    if (visibilityList.length != data.length) {
      visibilityList = List.generate(data.length, (_) => false);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Saved Passwords"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
      ),

      body: data.isEmpty
          ? Center(
              child: Text(
                "No passwords saved",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];

                return Container(
                  margin: EdgeInsets.only(bottom: 12, top: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🌐 WEBSITE
                        Center(
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.blue.shade100,
                                child: Icon(Icons.language, color: Colors.blue),
                              ),
                              SizedBox(height: 6),
                              Text(
                                item.site,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 12),

                        // 👤 USERNAME
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.purple.shade100,
                              child: Icon(Icons.person, color: Colors.purple),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item.username,
                                style: TextStyle(fontSize: 17),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),

                        // 🔑 PASSWORD
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.red.shade100,
                              child: Icon(Icons.lock, color: Colors.red),
                            ),
                            SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                visibilityList[index]
                                    ? item.password
                                    : "•" * item.password.length,
                                style: TextStyle(
                                  fontSize: 18,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),

                            IconButton(
                              icon: Icon(
                                visibilityList[index]
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  visibilityList[index] =
                                      !visibilityList[index];
                                });
                              },
                            ),
                          ],
                        ),

                        Divider(height: 20),

                        // ACTIONS
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            // ✏️ EDIT
                            TextButton.icon(
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditPage(password: item, index: index),
                                  ),
                                );
                                setState(() {});
                              },
                              icon: Icon(Icons.edit, color: Colors.blue),
                              label: Text(
                                "Edit",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ),

                            SizedBox(width: 8),

                            // ❌ DELETE
                            TextButton.icon(
                              onPressed: () => deletePassword(index),
                              icon: Icon(Icons.delete, color: Colors.red),
                              label: Text(
                                "Delete",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
