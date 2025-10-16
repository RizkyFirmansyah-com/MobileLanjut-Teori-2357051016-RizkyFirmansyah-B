// Mengimpor library Material Design bawaan Flutter
// Library ini menyediakan widget dasar seperti Scaffold, AppBar, Text, Container, dsb
import 'package:flutter/material.dart';

// ===== Halaman Profil Mahasiswa =====
// Menggunakan StatelessWidget karena datanya statis (tidak berubah)
class ProfileScreen extends StatelessWidget {
  // Konstruktor default tanpa parameter
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold digunakan untuk membuat struktur dasar halaman
    // Memiliki AppBar di atas dan Body di bawah
    return Scaffold(
      // ===== AppBar di bagian atas =====
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'), // Judul halaman di bagian atas
      ),

      // ===== Bagian isi utama (Body) =====
      body: Padding(
        padding: const EdgeInsets.all(20), // Memberikan jarak dari tepi layar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Semua elemen teks rata kiri
          children: [
            // ===== Tiga data profil utama mahasiswa =====
            // Masing-masing menggunakan widget _info() di bawah
            _info('Nama', 'Rizky Firmansyah'),
            _info('NPM', '2357051016'),
            _info('Kelas', 'Kelas B'),

            // Memberikan jarak vertikal sebelum tombol
            const SizedBox(height: 30),

            // ===== Tombol untuk kembali ke halaman Dashboard =====
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                // Navigator.pop digunakan untuk menutup halaman ini
                // dan kembali ke halaman sebelumnya (Dashboard)
                icon: const Icon(Icons.arrow_back), // Ikon panah kiri
                label: const Text('Kembali ke Dashboard'), // Teks di tombol
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Widget _info(): menampilkan satu baris data profil =====
  // Parameter:
  // label → judul kecil (misal: “Nama”)
  // value → isi data (misal: “Rizky Firmansyah”)
  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16), // Jarak antar baris info
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Teks rata kiri
        children: [
          // Label kecil di atas kotak data (contoh: “Nama”, “NPM”, “Kelas”)
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey, // warna abu-abu agar tidak mencolok
            ),
          ),

          const SizedBox(height: 5), // Spasi kecil antara label dan kotak data

          // ===== Kotak berisi nilai data =====
          Container(
            width: double.infinity, // Lebar mengikuti layar
            padding: const EdgeInsets.all(14), // Jarak dalam kotak
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26), // Garis pinggir abu muda
              borderRadius: BorderRadius.circular(10), // Sudut membulat
            ),
            child: Text(
              value, // Nilai data (misal: “Rizky Firmansyah”)
              style: const TextStyle(fontSize: 16), // Ukuran teks isi
            ),
          ),
        ],
      ),
    );
  }
}
