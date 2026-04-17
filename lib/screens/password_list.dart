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

  void deletePassword(String id) {
    passwordService.deletePassword(id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final data = passwordService.getAllPasswords();

    if (visibilityList.length != data.length) {
      visibilityList = List.generate(data.length, (_) => false);
    }

    void showDeleteDialog(String id) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Delete Password"),
          content: const Text("Are you sure you want to delete this password?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                passwordService.deletePassword(id);
                Navigator.pop(context); // close dialog
                setState(() {}); // refresh UI
              },
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Saved Passwords", style: TextStyle(color: Colors.white)),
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
                "No saved passwords found",
                style: TextStyle(fontSize: 19, color: Colors.grey),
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

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EditPage(password: item),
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

                            TextButton.icon(
                              onPressed: () => showDeleteDialog(item.id),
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
