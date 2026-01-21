class Movie {
  final int? id;
  final int? harga;
  final String? judul;
  final String? deskripsi;
  final String? durasi;

  Movie({this.id, this.harga, this.judul, this.deskripsi, this.durasi});

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      // Penanganan null safety jika harga datang sebagai string atau int
      harga: json['harga'] is String
          ? int.tryParse(json['harga'])
          : json['harga'],
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      durasi: json['durasi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // Pastikan 'id' TIDAK dikirim saat tambah data agar tidak konflik dengan auto-increment database
      'judul': judul,
      'harga': harga
          .toString(), // COBA UBAH KE STRING: Banyak API Laravel menyimpan harga sebagai string/varchar di database
      'deskripsi': deskripsi,
      'durasi': durasi,
    };
  }
}
