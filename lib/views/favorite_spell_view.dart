import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';

class FavoriteSpellView extends StatelessWidget {
  final SpellController spellController = Get.find<SpellController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spell'), [cite: 120]
      ),
      body: Obx(() {
        if (spellController.favoriteSpells.isEmpty) {
          return const Center(child: Text('Belum ada mantra favorit terdaftar.'));
        }
        return ListView.builder(
          itemCount: spellController.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = spellController.favoriteSpells[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: const Icon(Icons.auto_stories),
                title: Text(spell.spell, style: const TextStyle(fontWeight: FontWeight.bold)), [cite: 48, 121]
                subtitle: Text(spell.use), [cite: 48, 122]
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red), [cite: 49]
                  onPressed: () => spellController.removeFavorite(spell), [cite: 49]
                ),
              ),
            );
          },
        );
      }),
    );
  }
}