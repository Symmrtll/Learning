class MahasiswaValidator {
  static String? validasiNpm(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'NPM Tidak Boleh Kosong';
    }
    return null;
  }

  static String? validasiNama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama Tidak Boleh Kosong';
    }
    return null;
  }

  static String? validasiAlamat(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Alamat Tidak Boleh Kosong';
    }
    return null;
  }
}
