// Mengimpor library Material bawaan Flutter untuk membangun antarmuka UI
import 'package:flutter/material.dart';

// Mengimpor halaman Dashboard dan Login agar bisa diatur sebagai route di aplikasi
import 'package:myapp/screens/dashboard_screen.dart';
import 'package:myapp/screens/login_screen.dart';

// Fungsi utama aplikasi Flutter
// Fungsi ini akan dijalankan pertama kali ketika aplikasi dibuka
void main() => runApp(const TaskMateApp());

/// Widget utama aplikasi (root)
/// Menggunakan StatelessWidget karena tidak memiliki state yang berubah
class TaskMateApp extends StatelessWidget {
  const TaskMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ===== Tema dasar aplikasi =====
    // ThemeData digunakan untuk menentukan warna, gaya, dan tampilan umum
    final base = ThemeData(
      useMaterial3: true, // Mengaktifkan Material Design versi 3
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF16A085), // Warna utama (teal/hijau toska)
      ),
    );

    // ===== Struktur utama aplikasi =====
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan tulisan “debug” di pojok kanan atas
      title: 'TaskMate', // Judul aplikasi

      // ===== Pengaturan tema aplikasi =====
      theme: base.copyWith(
        scaffoldBackgroundColor: const Color(0xFFF4F7F8), // Warna latar halaman utama
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white, // Warna AppBar
          elevation: 1, // Bayangan tipis di bawah AppBar
        ),

        // Tema bawaan untuk semua TextField (input form)
        inputDecorationTheme: base.inputDecorationTheme.copyWith(
          isDense: true, // Membuat form lebih rapat
          filled: true, // Memberi warna latar belakang
          fillColor: Colors.white, // Warna latar belakang input
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          // Border input dengan sudut membulat
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // ===== Routing Halaman =====
      // Tidak ada splash screen, langsung buka halaman Login
      initialRoute: LoginScreen.route, // Halaman pertama kali dibuka

      // Daftar semua route (rute navigasi) di aplikasi
      routes: {
        // Route login → membuka halaman LoginScreen
        LoginScreen.route: (_) => const LoginScreen(),

        // Route dashboard → membuka halaman DashboardScreen
        DashboardScreen.route: (_) => const DashboardScreen(),
      },
    );
  }
}
