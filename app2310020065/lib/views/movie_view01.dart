import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/movie_controller.dart';
import 'tambah_data.dart';
import 'ubah_movie.dart';

class MovieView01 extends StatelessWidget {
  // Mengambil instance controller yang sudah di-put di main atau view sebelumnya
  final MovieController controller = Get.put(MovieController());

  MovieView01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Movie"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.ambilData(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.movieList.isEmpty) {
          return const Center(child: Text("Data Movie Kosong"));
        }
        return ListView.builder(
          itemCount: controller.movieList.length,
          itemBuilder: (context, index) {
            final movie = controller.movieList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              elevation: 3,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.movie, color: Colors.white),
                ),
                // Menggunakan operator ?? "" untuk menghindari error Null Safety
                title: Text(
                  movie.judul ?? "Judul Kosong",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Harga: Rp ${movie.harga}"),
                    Text("Durasi: ${movie.durasi ?? '-'}"),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () =>
                          Get.to(() => UbahMovieView(movie: movie)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _dialogHapus(movie),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => TambahDataView()),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Fungsi tambahan untuk konfirmasi hapus sesuai standar aplikasi yang baik
  void _dialogHapus(movie) {
    Get.defaultDialog(
      title: "Hapus Data",
      middleText: "Yakin ingin menghapus movie ${movie.judul}?",
      onConfirm: () {
        controller.hapusData(movie.id?.toString() ?? "0");
        Get.back();
      },
      textConfirm: "Ya",
      textCancel: "Batal",
      confirmTextColor: Colors.white,
    );
  }
}
