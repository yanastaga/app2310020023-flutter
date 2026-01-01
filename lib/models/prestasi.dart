class Prestasi {
  final String? id; // auto increment Laravel
  final String idPrestasi;
  final String nis;
  final String namaPrestasi;
  final String keterangan;

  Prestasi({
    this.id,
    required this.idPrestasi,
    required this.nis,
    required this.namaPrestasi,
    required this.keterangan,
  });

  factory Prestasi.fromJson(Map<String, dynamic> json) {
    return Prestasi(
      id: json['id'].toString(),
      idPrestasi: json['id_prestasi'],
      nis: json['nis'],
      namaPrestasi: json['nm_prestasi'],
      keterangan: json['keterangan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_prestasi': idPrestasi,
      'nis': nis,
      'nm_prestasi': namaPrestasi,
      'keterangan': keterangan,
    };
  }
}
