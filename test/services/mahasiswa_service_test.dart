import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kdmp_wowo/services/mahasiswa_service.dart';

void main() {
  group('MahasiswaService CRUD Unit Test', () {
    test('getMahasiswa memetakan JSON list menjadi List<Mahasiswa>', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.path, endsWith('/read.php'));
        return http.Response(
          jsonEncode([
            {
              'id': '1',
              'npm': '24161562035',
              'nama': 'Syamrotul Fuat',
              'alamat': 'Tulungagung',
            },
          ]),
          200,
        );
      });

      final service = MahasiswaService(client: mockClient);
      final list = await service.getMahasiswa();

      expect(list.length, 1);
      expect(list.first.npm, '24161562035');
      expect(list.first.nama, 'Syamrotul Fuat');
    });

    test('createMahasiswa mengembalikan true saat HTTP 200', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.path, endsWith('/create.php'));
        expect(request.bodyFields['npm'], '24161562035');
        return http.Response('{"Pesan":"Sukses"}', 200);
      });

      final service = MahasiswaService(client: mockClient);
      final result = await service.createMahasiswa(
        npm: '24161562035',
        nama: 'Fuat',
        alamat: 'Wonokromo',
      );

      expect(result, isTrue);
    });

    test('updateMahasiswa mengembalikan true saat HTTP 200', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.path, endsWith('/update.php'));
        expect(request.bodyFields['id'], '1');
        return http.Response('{"Pesan":"Sukses"}', 200);
      });

      final service = MahasiswaService(client: mockClient);
      final result = await service.updateMahasiswa(
        id: '1',
        npm: '24161562035',
        nama: 'Fuat Updated',
        alamat: 'Tulungagung',
      );

      expect(result, isTrue);
    });

    test(
      'deleteMahasiswa mengembalikan pesan Sukses dari server PHP',
      () async {
        final mockClient = MockClient((request) async {
          expect(request.url.path, endsWith('/delete.php'));
          expect(request.bodyFields['npm'], '24161562035');
          return http.Response(jsonEncode({'Pesan': 'Sukses'}), 200);
        });

        final service = MahasiswaService(client: mockClient);
        final pesan = await service.deleteMahasiswa('24161562035');

        expect(pesan, 'Sukses');
      },
    );
  });
}
