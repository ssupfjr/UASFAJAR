<?php

namespace App\Http\Controllers;

use App\Models\Movie;
use App\Models\Produk;
use Illuminate\Http\Request;

class MovieController extends Controller
{
    // Mengambil semua data produk [cite: 31, 86]
    public function index()
    {
        return Movie::all();
    }

    // Menyimpan data produk baru [cite: 32, 86]
    public function store(Request $request)
    {
        $request->validate([
            'id' => 'required|string',
            'harga'    => 'required|numeric',
            'judul'       => 'required|string',
            'deskripsi'        => 'required|string',
            'durasi'            => 'required|numeric',
        ]);

        $movie = Movie::create($request->all());
        return response()->json($movie, 201);
    }

    // Menampilkan detail satu produk [cite: 33, 87]
    public function show($id)
    {
        return Movie::findOrFail($id);
    }

    // Memperbarui data produk [cite: 33, 88]
    public function update(Request $request, $id)
    {
        $movie = Movie::findOrFail($id);
        
        $movie->update($request->all());
        return response()->json($movie, 200);
    }

    // Menghapus data produk [cite: 34, 89]
    public function destroy($id)
    {
        $movie = Movie::findOrFail($id);
        $movie->delete();

        return response()->json(null, 204);
    }
}