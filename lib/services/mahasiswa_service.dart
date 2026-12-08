import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/mahasiswa_model.dart';

class MahasiswaService {
  final http.Client client;
  final String baseUrl;

  MahasiswaService({
    http.Client? client,
    this.baseUrl = 'http://10.0.2.2/server_new',
  }) : client = client ?? http.Client();

  Future<List<Mahasiswa>> getMahasiswa() async {
    final response = await client.get(Uri.parse('$baseUrl/read.php'));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        return decoded
            .map((item) => Mahasiswa.fromJson(Map<String, dynamic>.from(item)))
            .toList();
      }
      return [];
    }
    throw Exception('Gagal memuat data (HTTP ${response.statusCode})');
  }

  Future<bool> createMahasiswa({
    required String npm,
    required String nama,
    required String alamat,
  }) async {
    final response = await client.post(
      Uri.parse('$baseUrl/create.php'),
      body: {'npm': npm, 'nama': nama, 'alamat': alamat},
    );
    return response.statusCode == 200;
  }

  Future<bool> updateMahasiswa({
    required String id,
    required String npm,
    required String nama,
    required String alamat,
  }) async {
    final response = await client.post(
      Uri.parse('$baseUrl/update.php'),
      body: {'id': id, 'npm': npm, 'nama': nama, 'alamat': alamat},
    );
    return response.statusCode == 200;
  }

  Future<String> deleteMahasiswa(String npm) async {
    final response = await client.post(
      Uri.parse('$baseUrl/delete.php'),
      body: {'npm': npm},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is Map && decoded['Pesan'] != null) {
        return decoded['Pesan'].toString();
      }
      return 'Gagal';
    }
    throw Exception('Gagal menghapus data (HTTP ${response.statusCode})');
  }
}
