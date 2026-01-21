import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/movie.dart';

class MovieController extends GetxController {
  // 1. Definisikan transaksiList agar tidak error "undefined_getter"
  var movieList = <Movie>[].obs;
  final String url = "http://127.0.0.1:8000/api/movie";

  @override
  void onInit() {
    ambilData();
    super.onInit();
  }

  // 2. Definisikan ambilData agar tidak error "undefined_method"
  Future<void> ambilData() async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        Iterable data = json.decode(response.body);
        movieList.assignAll(data.map((e) => Movie.fromJson(e)).toList());
      }
    } catch (e) {
      Get.snackbar("Error", "Gagal load data: $e");
    }
  }

  // 3. Definisikan tambahData
  Future<void> tambahData(Movie data) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data.toJson()),
    );

    // Pastikan angka 201 ada di sini!
    if (response.statusCode == 201 || response.statusCode == 200) {
      ambilData(); // Refresh list
      Get.back(); // Tutup form tambah
    } else {
      // Cetak di console untuk melihat alasan Laravel menolak data
      print("Respon Gagal: ${response.body}");
    }
  }

  // 4. Definisikan updateData
  Future<void> updateData(String id, Movie data) async {
    final response = await http.put(
      Uri.parse("$url/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data.toJson()),
    );
    if (response.statusCode == 200) {
      ambilData();
      Get.back();
    }
  }

  // 5. Definisikan hapusData
  Future<void> hapusData(String id) async {
    final response = await http.delete(Uri.parse("$url/$id"));
    if (response.statusCode == 200) {
      ambilData();
    }
  }
}
