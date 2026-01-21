<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Movie extends Model
{
    use HasFactory;

    // Nama tabel di database
    protected $table = 'movie'; 
    
    // Primary key jika bukan 'id'
    protected $primaryKey = 'id'; 

    // Kolom yang boleh diisi (WAJIB ADA)
    protected $fillable = [
        'harga', 
        'judul', 
        'deskripsi', 
        'durasi'
    ];
}