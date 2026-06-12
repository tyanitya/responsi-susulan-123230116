import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class ProfileView extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    String username = authController.getLoggedInUser(); [cite: 52]
    
    String firstLetter = username.isNotEmpty ? username[0].toUpperCase() : '?'; [cite: 51]

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.deepPurple[100],
                child: Text(
                  firstLetter, [cite: 51, 123]
                  style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                username, [cite: 52, 125]
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: const [
                      Text(
                        'Kesan & Pesan Praktikum TPM:', [cite: 53]
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Praktikum TPM menyenangkan, membuat saya bahagia setiap mengerjakan tugas-tugasnya.', [cite: 126]
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => authController.logout(),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red[400]),
                child: const Text('Logout', style: TextStyle(color: Colors.white)), [cite: 127]
              )
            ],
          ),
        ),
      ),
    );
  }
}