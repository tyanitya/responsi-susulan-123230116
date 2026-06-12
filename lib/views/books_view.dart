import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import '../controllers/auth_controller.dart';

class BooksView extends StatelessWidget {
  const BooksView({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi BookController ke dalam layar
    final BookController bookController = Get.put(BookController());
    final AuthController authController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Books'),
        backgroundColor: Colors.deepPurple, // Opsional: Samakan tema agar aesthetic
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person), 
            onPressed: () => Get.toNamed('/profile')
          ),
          IconButton(
            icon: const Icon(Icons.logout), 
            onPressed: () => authController.logout()
          ),
        ],
      ),
      body: Obx(() {
        if (bookController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (bookController.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              bookController.errorMessage.value, 
              style: const TextStyle(color: Colors.red)
            )
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: bookController.bookList.length,
          itemBuilder: (context, index) {
            final book = bookController.bookList[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    book.cover, 
                    width: 50, 
                    fit: BoxFit.cover, 
                    errorBuilder: (c, e, s) => const Icon(Icons.book, color: Colors.deepPurple)
                  ),
                ),
                title: Text(
                  book.title, 
                  style: const TextStyle(fontWeight: FontWeight.bold)
                ),
                subtitle: Text('Released: ${book.releaseDate}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                // FIX: Mengirim objek buku dengan cara aman via GetX Arguments
                onTap: () {
                  Get.toNamed('/detail', arguments: book);
                },
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/spells'),
        label: const Text('Spells Menu'),
        icon: const Icon(Icons.auto_stories),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
    );
  }
}