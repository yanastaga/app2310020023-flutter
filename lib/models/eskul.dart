class Eskul {
  final String? id; // auto increment dari Laravel
  final String idEskul;
  final String nis;
  final String namaEskul;
  final String nilai;
  final String keterangan;

  Eskul({
    this.id,
    required this.idEskul,
    required this.nis,
    required this.namaEskul,
    required this.nilai,
    required this.keterangan,
  });

  factory Eskul.fromJson(Map<String, dynamic> json) {
    return Eskul(
      id: json['id'].toString(),
      idEskul: json['id_eskul'],
      nis: json['nis'],
      namaEskul: json['nama_eskul'],
      nilai: json['nilai'],
      keterangan: json['keterangan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_eskul': idEskul,
      'nis': nis,
      'nama_eskul': namaEskul,
      'nilai': nilai,
      'keterangan': keterangan,
    };
  }
}
