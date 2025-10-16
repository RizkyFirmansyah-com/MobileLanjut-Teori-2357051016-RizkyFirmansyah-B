import 'package:flutter/material.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/screens/profile_screen.dart';


/// Dashboard: menampilkan List tugas + tombol tambah (dummy)
class DashboardScreen extends StatefulWidget {
  static const String route = '/dashboard';
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Data tugas sederhana (judul, mata kuliah, status)
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Ringkas Bab 3', 'course': 'Sistem Pakar', 'done': false},
    {'title': 'Prototype Login', 'course': 'Sistem Interaksi', 'done': true},
    {'title': 'CRUD Mahasiswa', 'course': 'Pemrograman Web', 'done': false},
  ];

  void _toggleDone(int index, bool? value) {
    setState(() => _tasks[index]['done'] = value ?? false);
  }

  void _addDummyTask() {
    setState(() {
      _tasks.add({
        'title': 'Tugas Baru #${_tasks.length + 1}',
        'course': 'Metodologi Penelitian',
        'done': false,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Kartu item tugas
    Widget taskTile(int i) {
      final t = _tasks[i];
      return Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: CircleAvatar(
            // backgroundColor: const Color(0xFF16A085).withOpacity(.12),
            child: Icon(
              t['done'] ? Icons.check_circle : Icons.schedule,
              color: const Color(0xFF16A085),
            ),
          ),
          title: Text(
            t['title'],
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(t['course']),
          trailing: Checkbox(
            value: t['done'] as bool,
            onChanged: (v) => _toggleDone(i, v),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false,
            actions: [
        // Tombol profil
        IconButton(
          tooltip: 'Lihat Profil',
          icon: const Icon(Icons.account_circle),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          },
        ),

        // Tombol logout sederhana
        IconButton(
          tooltip: 'Keluar',
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              LoginScreen.route,
              (_) => false,
            );
          },
        ),
      ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Hai, selamat datang di TaskMate',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            const Text(
              'Daftar Tugas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ===== List tugas (memenuhi requirement "terdapat sebuah List") =====
            ...List.generate(_tasks.length, taskTile),

            const SizedBox(height: 20),

            // Tombol tambah (dummy) agar interaktif
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _addDummyTask,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Tugas Baru'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A085),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
