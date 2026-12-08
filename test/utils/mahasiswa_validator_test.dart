import 'package:flutter_test/flutter_test.dart';
import 'package:kdmp_wowo/utils/mahasiswa_validator.dart';

void main() {
  group('MahasiswaValidator Unit Test', () {
    test('validasiNpm mengembalikan pesan error saat kosong', () {
      expect(MahasiswaValidator.validasiNpm(''), 'NPM Tidak Boleh Kosong');
      expect(MahasiswaValidator.validasiNpm('   '), 'NPM Tidak Boleh Kosong');
    });

    test('validasiNpm mengembalikan null saat terisi', () {
      expect(MahasiswaValidator.validasiNpm('24161562035'), isNull);
    });

    test('validasiNama mengembalikan pesan error saat kosong', () {
      expect(MahasiswaValidator.validasiNama(''), 'Nama Tidak Boleh Kosong');
    });

    test('validasiNama mengembalikan null saat terisi', () {
      expect(MahasiswaValidator.validasiNama('Syamrotul Fuat'), isNull);
    });

    test('validasiAlamat mengembalikan pesan error saat kosong', () {
      expect(
        MahasiswaValidator.validasiAlamat(''),
        'Alamat Tidak Boleh Kosong',
      );
    });

    test('validasiAlamat mengembalikan null saat terisi', () {
      expect(MahasiswaValidator.validasiAlamat('Wonokromo, Gondang'), isNull);
    });
  });
}
