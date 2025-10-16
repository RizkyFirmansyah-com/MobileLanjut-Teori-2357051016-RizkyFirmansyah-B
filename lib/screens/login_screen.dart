import 'package:flutter/material.dart'; // library UI bawaan Flutter
import 'package:myapp/screens/dashboard_screen.dart'; // import halaman dashboard

/// Layar Login sederhana dengan Form & validasi
class LoginScreen extends StatefulWidget {
  static const route = '/signin'; // nama route untuk navigasi ke halaman ini
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Key untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk input email dan password
  final _email = TextEditingController();
  final _pass = TextEditingController();

  bool _obscure = true; // menyembunyikan password
  bool _loading = false; // indikator loading ketika login ditekan

  @override
  void dispose() {
    // membuang controller agar tidak bocor memori
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  // Fungsi ketika tombol "Masuk" ditekan
  Future<void> _submit() async {
    // validasi form, jika salah maka return
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true); // tampilkan loading

    // simulasi proses login (delay 0.6 detik)
    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() => _loading = false); // matikan loading

    // jika sukses, pindah ke halaman Dashboard
    Navigator.pushReplacementNamed(context, DashboardScreen.route);
  }

  @override
  Widget build(BuildContext context) {
    // tombol utama reusable
    Widget primaryButton(String label, VoidCallback onTap) => SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: _loading ? null : onTap, // disable saat loading
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF16A085), // warna tombol
          foregroundColor: Colors.white, // warna teks
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // sudut membulat
          ),
        ),
        child: _loading
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator( // indikator loading kecil
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(label), // teks tombol
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView( // biar bisa discroll di layar kecil
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420), // batas lebar tampilan
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== Bagian Header / Logo =====
                  Center(
                    child: Column(
                      children: const [
                        Icon(
                          Icons.task_alt, // ikon logo TaskMate
                          size: 72,
                          color: Color(0xFF16A085), // warna hijau kebiruan
                        ),
                        SizedBox(height: 8),
                        Text(
                          'TaskMate', // nama aplikasi
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),
                  const Text(
                    'Masuk untuk mengelola tugasmu', // teks deskripsi kecil
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 10),

                  // ===== Kartu Form Login =====
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey, // kaitkan dengan GlobalKey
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
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'nama@email.com', // placeholder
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
                          TextFormField(
                            controller: _pass,
                            obscureText: _obscure, // menyembunyikan karakter
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _submit(),
                            decoration: InputDecoration(
                              hintText: 'password',
                              // ikon untuk toggle lihat/sembunyi password
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility // jika disembunyikan
                                      : Icons.visibility_off, // jika terlihat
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

                          // ===== Tombol Lewati (langsung ke Dashboard) =====
                          Center(
                            child: TextButton(
                              onPressed: () =>
                                  Navigator.pushReplacementNamed(
                                context,
                                DashboardScreen.route, // langsung buka dashboard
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
