// Mengimpor library bawaan Flutter yang berisi komponen UI seperti Scaffold, AppBar, TextFormField, dsb
import 'package:flutter/material.dart';

// Mengimpor file dashboard agar nanti bisa dipanggil saat login sukses
import 'package:myapp/screens/dashboard_screen.dart';

/// Kelas utama untuk halaman Login
/// Menggunakan StatefulWidget karena ada elemen yang berubah (state) seperti loading, input, dan toggle password
class LoginScreen extends StatefulWidget {
  // Menyimpan nama route agar mudah digunakan saat navigasi
  static const route = '/signin';

  // Konstruktor default
  const LoginScreen({super.key});

  // Membuat state untuk widget ini
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Kelas State untuk LoginScreen
class _LoginScreenState extends State<LoginScreen> {
  // Membuat key global untuk form agar bisa divalidasi
  final _formKey = GlobalKey<FormState>();

  // Controller untuk menangani input email dan password
  final _email = TextEditingController();
  final _pass = TextEditingController();

  // Variabel boolean untuk menyembunyikan atau menampilkan password
  bool _obscure = true;

  // Variabel boolean untuk menandakan proses loading saat login
  bool _loading = false;

  // Fungsi dispose() dijalankan ketika halaman dihapus dari memori
  // Berguna untuk membersihkan controller agar tidak terjadi memory leak
  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  // Fungsi yang dipanggil saat tombol "Masuk" ditekan
  Future<void> _submit() async {
    // Mengecek apakah form sudah valid, kalau belum maka keluar dari fungsi
    if (!_formKey.currentState!.validate()) return;

    // Mengaktifkan indikator loading
    setState(() => _loading = true);

    // Simulasi proses login dengan delay selama 600 milidetik
    await Future.delayed(const Duration(milliseconds: 600));

    // Mengecek apakah halaman masih aktif di layar
    if (!mounted) return;

    // Matikan indikator loading
    setState(() => _loading = false);

    // Pindah ke halaman Dashboard, menggantikan halaman login
    Navigator.pushReplacementNamed(context, DashboardScreen.route);
  }

  @override
  Widget build(BuildContext context) {
    // Widget tombol utama reusable dengan label dan aksi tertentu
    Widget primaryButton(String label, VoidCallback onTap) => SizedBox(
      width: double.infinity, // tombol penuh selebar layar
      height: 46, // tinggi tombol
      child: ElevatedButton(
        onPressed: _loading ? null : onTap, // tombol tidak bisa ditekan saat loading
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF16A085), // warna hijau toska
          foregroundColor: Colors.white, // warna teks putih
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // sudut melengkung
          ),
        ),
        // Jika sedang loading tampilkan CircularProgressIndicator, kalau tidak tampilkan teks label
        child: _loading
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(label),
      ),
    );

    // Struktur utama halaman login
    return Scaffold(
      body: SafeArea(
        child: Center(
          // Membungkus konten agar bisa di-scroll jika layar kecil
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420), // batas lebar maksimal tampilan
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== Bagian Header / Logo =====
                  Center(
                    child: Column(
                      children: const [
                        // Ikon logo aplikasi
                        Icon(
                          Icons.task_alt,
                          size: 72,
                          color: Color(0xFF16A085),
                        ),
                        SizedBox(height: 8),
                        // Teks nama aplikasi
                        Text(
                          'TaskMate',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Deskripsi kecil di bawah logo
                  const Text(
                    'Masuk untuk mengelola tugasmu',
                    style: TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 10),

                  // ===== Kartu form login =====
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    decoration: BoxDecoration(
                      color: Colors.white, // warna latar form
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12, // bayangan lembut
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey, // hubungkan form dengan GlobalKey
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ===== Input Email =====
                          const Text(
                            'Email',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // TextFormField untuk input email
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'nama@email.com',
                            ),
                            validator: (v) {
                              // validasi isi email
                              if (v == null || v.trim().isEmpty) {
                                return 'Email wajib diisi';
                              }
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
                                return 'Format email tidak valid';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          // ===== Input Password =====
                          const Text(
                            'Password',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // TextFormField untuk input password
                          TextFormField(
                            controller: _pass,
                            obscureText: _obscure, // sembunyikan karakter password
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _submit(), // tekan enter langsung submit
                            decoration: InputDecoration(
                              hintText: 'password',
                              suffixIcon: IconButton(
                                // Tombol mata untuk melihat/menyembunyikan password
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () =>
                                    setState(() => _obscure = !_obscure),
                              ),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Password wajib diisi'
                                    : null,
                          ),

                          const SizedBox(height: 16),

                          // ===== Tombol Masuk =====
                          primaryButton('Masuk', _submit),

                          const SizedBox(height: 8),

                          // ===== Tombol Lewati =====
                          Center(
                            child: TextButton(
                              onPressed: () =>
                                  Navigator.pushReplacementNamed(
                                context,
                                DashboardScreen.route,
                              ),
                              child: const Text('Lewati (preview Dashboard)'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
