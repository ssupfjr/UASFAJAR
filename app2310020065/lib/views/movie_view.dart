import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/movie_controller.dart';
import 'tambah_data.dart';
import 'ubah_movie.dart';

class MovieView extends StatelessWidget {
  final MovieController controller = Get.put(MovieController());

  MovieView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Movie")),
      body: Obx(() {
        if (controller.movieList.isEmpty) {
          return const Center(child: Text("Tidak ada data movie"));
        }
        return ListView.builder(
          itemCount: controller.movieList.length,
          itemBuilder: (context, index) {
            final movie = controller.movieList[index];
            return ListTile(
              title: Text(movie.judul ?? ""),
              subtitle: Text("Harga: ${movie.harga} | Durasi: ${movie.durasi}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.hapusData(movie.id.toString()),
              ),
              onTap: () => Get.to(() => UbahMovieView(movie: movie)),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => TambahDataView()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
