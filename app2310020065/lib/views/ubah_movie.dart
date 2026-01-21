import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/movie_controller.dart';
import '../models/movie.dart';

class UbahMovieView extends StatelessWidget {
  final Movie movie;
  final MovieController controller = Get.find();

  final judulC = TextEditingController();
  final hargaC = TextEditingController();
  final deskripsiC = TextEditingController();
  final durasiC = TextEditingController();

  UbahMovieView({super.key, required this.movie}) {
    // Tambahkan ?? "" (artinya: jika null, maka isi dengan teks kosong)
    judulC.text = movie.judul ?? "";
    hargaC.text = movie.harga.toString();
    deskripsiC.text = movie.deskripsi ?? "";
    durasiC.text = movie.durasi ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Movie")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: judulC,
              decoration: const InputDecoration(labelText: "Judul"),
            ),
            TextField(
              controller: hargaC,
              decoration: const InputDecoration(labelText: "Harga"),
            ),
            TextField(
              controller: deskripsiC,
              decoration: const InputDecoration(labelText: "Deskripsi"),
            ),
            TextField(
              controller: durasiC,
              decoration: const InputDecoration(labelText: "Durasi"),
            ),
            ElevatedButton(
              onPressed: () {
                controller.updateData(
                  movie.id.toString(),
                  Movie(
                    judul: judulC.text,
                    harga: int.tryParse(hargaC.text) ?? 0,
                    deskripsi: deskripsiC.text,
                    durasi: durasiC.text,
                  ),
                );
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
