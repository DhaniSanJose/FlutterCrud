import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

const String baseUrl = "http://192.168.50.113:5000/api/users";

class ApiService {
  // get all

  static Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }

  // CREATE
  static Future<void> addUser(String name, String email, int age) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "age": age}),
    );
  }

  // UPDATE

  static Future<void> updateUser(
    int id,
    String name,
    String email,
    int age,
  ) async {
    await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "age": age}),
    );
  }

  // DELETE
  static Future<void> deleteUser(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
