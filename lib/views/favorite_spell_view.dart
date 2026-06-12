import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart'; 
import '../models/spell_model.dart';           

class FavoriteSpellView extends StatelessWidget {
  const FavoriteSpellView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController spellController = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorite Spells'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (spellController.favoriteList.isEmpty) {
          return const Center(
            child: Text(
              'Belum ada mantra favorit tersimpan.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: spellController.favoriteList.length,
          itemBuilder: (context, index) {
            final Spell spellObj = spellController.favoriteList[index];

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              elevation: 2,
              child: ListTile(
                title: Text(
                  spellObj.spell, 
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(spellObj.use),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => spellController.toggleFavorite(spellObj),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}