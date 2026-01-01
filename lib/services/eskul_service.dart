import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/eskul.dart';

class EskulService {
  static const String baseUrl =
      'http://localhost/service2310020023/public/api/eskul';

  // GET ALL DATA
  static Future<List<Eskul>> getEskul() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Eskul.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data eskul');
    }
  }

  // INSERT DATA
  static Future<bool> addEskul(Eskul eskul) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(eskul.toJson()),
    );

    return response.statusCode == 201 || response.statusCode == 200;
  }

  // UPDATE DATA
  static Future<bool> updateEskul(String id, Eskul eskul) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(eskul.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE DATA
  static Future<bool> deleteEskul(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    return response.statusCode == 200;
  }
}
