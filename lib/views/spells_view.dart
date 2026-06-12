import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../controllers/auth_controller.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Memanggil SpellController dan AuthController yang sudah terdaftar
    final SpellController spellController = Get.put(SpellController());
    final AuthController authController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), 
            onPressed: () => authController.logout()
          ),
        ],
      ),
      body: Obx(() {
        if (spellController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: spellController.spellList.length,
          itemBuilder: (context, index) {
            final spell = spellController.spellList[index];
            
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              elevation: 2,
              child: ListTile(
                title: Text(
                  spell.spell, 
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text('Use: ${spell.use}'),
                ),
                // FIX: Bungkus IconButton dengan Obx agar mendeteksi perubahan state favoriteList secara instan
                trailing: Obx(() {
                  final isFav = spellController.isFavorite(spell.spell);
                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border, 
                      color: isFav ? Colors.red : null
                    ),
                    onPressed: () => spellController.toggleFavorite(spell),
                  );
                }),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton.icon(
              icon: const Icon(Icons.book, color: Colors.deepPurple), 
              label: const Text('Books', style: TextStyle(color: Colors.deepPurple)), 
              onPressed: () => Get.offAllNamed('/books')
            ),
            TextButton.icon(
              icon: const Icon(Icons.star, color: Colors.deepPurple), 
              label: const Text('Favorites', style: TextStyle(color: Colors.deepPurple)), 
              onPressed: () => Get.toNamed('/favorites')
            ),
          ],
        ),
      ),
    );
  }
}