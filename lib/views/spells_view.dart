import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../controllers/auth_controller.dart';
import 'favorite_spell_view.dart';

class SpellsView extends StatelessWidget {
  final SpellController spellController = Get.put(SpellController());
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'), [cite: 60]
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), [cite: 43]
            onPressed: () => authController.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (spellController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: spellController.spellsList.length,
          itemBuilder: (context, index) {
            final spell = spellController.spellsList[index];
            final isFav = spellController.isFavorite(spell);
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: const Icon(Icons.auto_stories),
                title: Text(spell.spell, style: const TextStyle(fontWeight: FontWeight.bold)), [cite: 42, 73]
                subtitle: Text(spell.use), [cite: 42, 74]
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border, [cite: 44]
                    color: isFav ? Colors.red : null,
                  ),
                  onPressed: () => spellController.toggleFavorite(spell), [cite: 44]
                ),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => Get.back(), [cite: 46]
                child: const Text('Books'), [cite: 91]
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () => Get.to(() => FavoriteSpellView()), [cite: 46]
                child: const Text('Favorites'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}