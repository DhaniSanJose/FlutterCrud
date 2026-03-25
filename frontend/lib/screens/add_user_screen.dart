import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddUserScreen extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add User")),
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
              child: Text("Save"),
              onPressed:
                  () async => {
                    await ApiService.addUser(
                      nameController.text,
                      emailController.text,
                      int.parse(ageController.text),
                    ),
                    Navigator.pop(context, true),
                  },
            ),
          ],
        ),
      ),
    );
  }
}
