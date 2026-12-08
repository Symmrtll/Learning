class Mahasiswa {
  final String id;
  final String npm;
  final String nama;
  final String alamat;

  const Mahasiswa({
    required this.id,
    required this.npm,
    required this.nama,
    required this.alamat,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json['id']?.toString() ?? '',
      npm: json['npm']?.toString() ?? '',
      nama: json['nama']?.toString() ?? '',
      alamat: json['alamat']?.toString() ?? '',
    );
  }

  Map<String, String> toMap() {
    return {'id': id, 'npm': npm, 'nama': nama, 'alamat': alamat};
  }
}
