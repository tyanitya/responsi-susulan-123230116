import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/book_model.dart'; // Memastikan model Book ter-import sempurna

class DetailBooksView extends StatelessWidget {
  const DetailBooksView({super.key});

  @override
  Widget build(BuildContext context) {
    // Menangkap data objek book yang dikirim via arguments dari BooksView
    final Book book = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  book.cover,
                  height: 280,
                  fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => const Icon(Icons.book, size: 120, color: Colors.deepPurple),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            // Di baris ini properti book.number akan terbaca dengan aman karena model sudah di-save
            Text(
              'Harry Potter Series #${book.number}',
              style: TextStyle(fontSize: 16, color: Colors.grey[600], fontStyle: FontStyle.italic),
            ),
            const Divider(height: 40, thickness: 1.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.calendar_month, color: Colors.deepPurple, size: 28),
                    const SizedBox(height: 4),
                    const Text('Release Date', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 2),
                    Text(book.releaseDate, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.menu_book, color: Colors.deepPurple, size: 28),
                    const SizedBox(height: 4),
                    const Text('Pages', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 2),
                    Text('${book.pages} pgs', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            const Divider(height: 40, thickness: 1.5),
            Align(
              alignment: Alignment.centerLeft,
              child: const Text(
                'Synopsis',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.deepPurple),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.description,
              style: const TextStyle(fontSize: 15, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}