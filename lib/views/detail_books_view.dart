import 'package:flutter/material.dart';
import '../models/book_model.dart';

class DetailBooksView extends StatelessWidget {
  final Book book;

  const DetailBooksView({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title ?? 'Detail Buku'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Utama Buku
            Text(
              book.title ?? '-',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: bold,
              ),
            ),
            const SizedBox(height: 8),
            
          
            if (book.originalTitle != null) ...[
              Text(
                "Original Title: ${book.originalTitle}",
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),
            ],

           
            Row(
              children: [
                Icon(Icons.calendar_today, size: 20, color: Colors.grey[700]),
                const SizedBox(width: 8),
                Text(
                  "Release Date: ${book.releaseDate ?? '-'}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.auto_stories, size: 20, color: Colors.grey[700]),
                const SizedBox(width: 8),
                Text(
                  "Pages: ${book.pages ?? '-'}",
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Divider(),
            const SizedBox(height: 12),

            // Deskripsi Buku
            const Text(
              "Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.description ?? 'Tidak ada deskripsi untuk buku ini.',
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}