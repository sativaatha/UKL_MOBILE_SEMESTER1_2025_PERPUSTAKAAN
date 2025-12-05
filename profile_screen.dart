import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context) {
    AuthService().logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false, 
    );
  }

  // List dummy untuk riwayat pinjam (Riwayat hanya menampilkan gambar buku)
  final List<String> _historyImages = const [
    'assets/Buku Misteri alam bawah laut.jpeg',
    'assets/Buku resep nenek.jpeg',
    'assets/Buku misteri berlian biru.jpeg',
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profil Pengguna'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN PROFIL ATAS ---
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                      'assets/profile.png',
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Sativa Atha Azzahra',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'user@Sativa1120.com',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      // Fungsi Edit Profil
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Fitur Edit Profil belum diimplementasikan.')),
                      );
                    },
                    child: const Text('Edit Profil'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- BAGIAN RIWAYAT PINJAM ---
            const Text(
              'Riwayat Pinjam',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            SizedBox(
              height: 180, 
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _historyImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            _historyImages[index],
                            height: 150,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),

            // --- TOMBOL LOGOUT ---
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () => _logout(context),
            ),
          ],
        ),
      ),
    );
  }
}