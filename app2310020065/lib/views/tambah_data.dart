import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/movie_controller.dart';
import '../models/movie.dart';

class TambahDataView extends StatelessWidget {
  final MovieController controller = Get.find();
  final hargaC = TextEditingController();
  final judulC = TextEditingController();
  final deskripsiC = TextEditingController();
  final durasiC = TextEditingController();

  TambahDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Data")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: hargaC,
              decoration: const InputDecoration(hintText: "Harga"),
            ),
            TextField(
              controller: judulC,
              decoration: const InputDecoration(hintText: "Judul"),
            ),
            TextField(
              controller: deskripsiC,
              decoration: const InputDecoration(hintText: "Deskripsi"),
            ),
            TextField(
              controller: durasiC,
              decoration: const InputDecoration(hintText: "Durasi"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.tambahData(
                  Movie(
                    harga: int.parse(hargaC.text),
                    judul: judulC.text,
                    deskripsi: deskripsiC.text,
                    durasi: durasiC.text,
                  ),
                );
              },
              child: const Text("Tambah Data"),
            ),
          ],
        ),
      ),
    );
  }
}
