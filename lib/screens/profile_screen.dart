import 'package:flutter/material.dart'; // Import library Material untuk UI Flutter

// ===== Halaman Profil Mahasiswa =====
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key}); // Konstruktor tanpa parameter

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold adalah struktur dasar layar (AppBar, Body, FloatingButton, dll)
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'), // Judul di AppBar
      ),

      // ===== Isi Halaman (Body) =====
      body: Padding(
        padding: const EdgeInsets.all(20), // Memberi jarak dari tepi layar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Teks rata kiri
          children: [
            // Tiga baris informasi profil mahasiswa
            _info('Nama', 'Rizky Firmansyah'), // Memanggil widget _info()
            _info('NPM', '2357051016'),
            _info('Kelas', 'Kelas B'),

            const SizedBox(height: 30), // Spasi vertikal

            // Tombol kembali ke Dashboard
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context), // Tutup halaman profil
                icon: const Icon(Icons.arrow_back), // Ikon panah kiri
                label: const Text('Kembali ke Dashboard'), // Teks tombol
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Widget Kecil untuk Menampilkan Informasi =====
  // _info() menerima label (contoh: "Nama") dan value (contoh: "Rizky Firmansyah")
  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16), // Jarak antar info
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label kecil berwarna abu (misal: "Nama")
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),

          const SizedBox(height: 5),

          // Kotak tampilan nilai (misal: "Rizky Firmansyah")
          Container(
            width: double.infinity, // Lebar penuh layar
            padding: const EdgeInsets.all(14), // Jarak dalam kotak
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26), // Garis pinggir abu
              borderRadius: BorderRadius.circular(10), // Sudut membulat
            ),
            child: Text(
              value,
              style: const TextStyle(fontSize: 16), // Ukuran teks isi
            ),
          ),
        ],
      ),
    );
  }
}
