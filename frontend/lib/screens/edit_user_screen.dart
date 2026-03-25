import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class EditUserScreen extends StatelessWidget {
  final User user;
  EditUserScreen({required this.user});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: user.name);
    final emailController = TextEditingController(text: user.email);
    final ageController = TextEditingController(text: user.age.toString());

    return Scaffold(
      appBar: AppBar(title: Text("Edit User")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: "Age"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Update"),
              onPressed: () async {
                await ApiService.updateUser(
                  user.id,
                  nameController.text,
                  emailController.text,
                  int.parse(ageController.text),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
