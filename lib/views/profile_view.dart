import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    // Menghubungkan ke AuthController yang sudah di-put di main.dart
    final AuthController authController = Get.find();
    
    // Mengambil string huruf pertama secara aman (Poin 6a)
    final String user = authController.username.value;
    final String initialLetter = user.isNotEmpty ? user[0].toUpperCase() : 'U';

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // 6a. Foto profil berupa karakter pertama username
            Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.deepPurple,
                child: Text(
                  initialLetter,
                  style: const TextStyle(fontSize: 44, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 6b. Menampilkan teks username yang sedang aktif login
            Text(
              user,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 32),
            
            // 6c & 6d. Menampilkan Kesan & Pesan Praktikum TPM
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.rate_review, color: Colors.deepPurple),
                        SizedBox(width: 8),
                        Text('Kesan Praktikum', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.deepPurple)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Timakasiii mas wijdan dan alfin T-T',
                      style: TextStyle(fontSize: 14, height: 1.4, color: Colors.black54),
                      textAlign: TextAlign.justify,
                    ),
                    Divider(height: 30, thickness: 1),
                    Row(
                      children: [
                        Icon(Icons.maps_ugc, color: Colors.deepPurple),
                        SizedBox(width: 8),
                        Text('Pesan Praktikum', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.deepPurple)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Sudahh muantapp keren poll. semangatt semangatt',
                      style: TextStyle(fontSize: 14, height: 1.4, color: Colors.black54),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}