import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prestasi.dart';

class PrestasiService {
  // SESUAI FLUTTER WEB + LARAGON
  static const String baseUrl =
      'http://localhost/service2310020023/public/api/prestasi';

  // GET ALL DATA
  static Future<List<Prestasi>> getPrestasi() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Prestasi.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data prestasi');
    }
  }

  // INSERT DATA
  static Future<bool> addPrestasi(Prestasi prestasi) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(prestasi.toJson()),
    );

    return response.statusCode == 201 || response.statusCode == 200;
  }

  // UPDATE DATA
  static Future<bool> updatePrestasi(String id, Prestasi prestasi) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(prestasi.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE DATA
  static Future<bool> deletePrestasi(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    return response.statusCode == 200;
  }
}
