import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:api/models/contact_model.dart';

class ApiService {
  final String url = "http://127.0.0.1:8000/api/get";

  Future<List<UserModel>> getUsers() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      final List users = body["data"]; // ambil bagian list-nya
      return users.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }
}
