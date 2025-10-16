// Mengimpor library Material Design bawaan Flutter
// berisi widget seperti Scaffold, AppBar, ListTile, Icon, dll
import 'package:flutter/material.dart';
// Mengimpor halaman login agar bisa dipanggil saat logout
import 'package:myapp/screens/login_screen.dart';

// Mengimpor halaman profil agar bisa dipanggil dari tombol profil
import 'package:myapp/screens/profile_screen.dart';


/// Kelas utama Dashboard
/// Menampilkan daftar tugas, tombol tambah tugas, dan akses ke profil
class DashboardScreen extends StatefulWidget {
  // Nama route untuk navigasi
  static const String route = '/dashboard';

  // Konstruktor default
  const DashboardScreen({super.key});

  // Membuat state untuk widget ini
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

// Kelas State yang berisi logika dan tampilan Dashboard
class _DashboardScreenState extends State<DashboardScreen> {
  // ====== DATA TUGAS SEDERHANA ======
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Ringkas Bab 3', 'course': 'Sistem Pakar', 'done': false},
    {'title': 'Prototype Login', 'course': 'Sistem Interaksi', 'done': true},
    {'title': 'CRUD Mahasiswa', 'course': 'Pemrograman Web', 'done': false},
  ];

  // Fungsi untuk mengganti status checklist tugas
  void _toggleDone(int index, bool? value) {
    // setState digunakan untuk memperbarui tampilan ketika data berubah
    setState(() => _tasks[index]['done'] = value ?? false);
  }

  // Fungsi untuk menambah tugas baru (dummy)
  void _addDummyTask() {
    setState(() {
      _tasks.add({
        'title': 'Tugas Baru #${_tasks.length + 1}', // judul otomatis
        'course': 'Metodologi Penelitian', // contoh mata kuliah
        'done': false, // default belum selesai
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Widget kecil untuk menampilkan satu item tugas dalam bentuk kartu
    Widget taskTile(int i) {
      final t = _tasks[i]; // ambil data tugas ke-i
      return Card(
        elevation: 0, // tanpa bayangan
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          // Ikon di sisi kiri kartu
          leading: CircleAvatar(
            // backgroundColor: const Color(0xFF16A085).withOpacity(.12),
            child: Icon(
              // jika sudah selesai, tampilkan ikon centang
              // kalau belum, tampilkan ikon jadwal
              t['done'] ? Icons.check_circle : Icons.schedule,
              color: const Color(0xFF16A085), // warna hijau toska
            ),
          ),
          // Judul tugas
          title: Text(
            t['title'],
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          // Nama mata kuliah di bawah judul
          subtitle: Text(t['course']),
          // Checkbox di sisi kanan kartu untuk menandai selesai/belum
          trailing: Checkbox(
            value: t['done'] as bool,
            onChanged: (v) => _toggleDone(i, v),
          ),
        ),
      );
    }

    // ====== STRUKTUR UTAMA DASHBOARD ======
    return Scaffold(
      // ===== AppBar di bagian atas =====
      appBar: AppBar(
        title: const Text('Dashboard'), // judul halaman
        backgroundColor: Colors.white, // warna latar AppBar
        elevation: 1, // efek bayangan tipis
        automaticallyImplyLeading: false, // hilangkan tombol back default

        // ===== Tombol-tombol di kanan AppBar =====
        actions: [
          // ===== Tombol Profil =====
          IconButton(
            tooltip: 'Lihat Profil', // teks saat di-hover
            icon: const Icon(Icons.account_circle), // ikon akun
            onPressed: () {
              // navigasi ke halaman profil
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),

          // ===== Tombol Logout =====
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Navigasi ke halaman login dan hapus semua halaman sebelumnya
              Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.route,
                (_) => false,
              );
            },
          ),
        ],
      ),

      // ===== Isi utama halaman Dashboard =====
      body: Padding(
        padding: const EdgeInsets.all(16.0), // jarak dari tepi layar
        child: ListView(
          children: [
            // ===== Sambutan pengguna =====
            const Text(
              'Hai, selamat datang di TaskMate',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 8),

            // ===== Judul daftar tugas =====
            const Text(
              'Daftar Tugas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ===== Menampilkan semua tugas =====
            // Spread operator "..." digunakan untuk menambahkan hasil generate ke ListView
            ...List.generate(_tasks.length, taskTile),

            const SizedBox(height: 20),

            // ===== Tombol tambah tugas =====
            SizedBox(
              width: double.infinity, // tombol selebar layar
              child: ElevatedButton.icon(
                onPressed: _addDummyTask, // fungsi tambah tugas
                icon: const Icon(Icons.add),
                label: const Text('Tambah Tugas Baru'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A085), // warna utama
                  foregroundColor: Colors.white, // teks putih
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // sudut melengkung
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
