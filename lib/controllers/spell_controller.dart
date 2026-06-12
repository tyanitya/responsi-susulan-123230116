import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../main.dart';

class SpellController extends GetxController {
  var isLoading = true.obs;
  var spellsList = <Spell>[].obs;
  var favoriteSpells = <Spell>[].obs;
  
  final box = GetStorage();
  late String currentUser;

  @override
  void onInit() {
    currentUser = box.read('username') ?? 'Guest';
    getSpells();
    loadFavorites();
    super.onInit();
  }

  void getSpells() async {
    try {
      isLoading(true);
      var spells = await ApiService.fetchSpells();
      spellsList.assignAll(spells);
    } finally {
      isLoading(false);
    }
  }

  // Key storage unik per user agar daftar favorit terpisah antar akun
  String get _favKey => 'fav_spells_$currentUser';

  void loadFavorites() {
    List<dynamic>? storedFavs = box.read(_favKey);
    if (storedFavs != null) {
      favoriteSpells.assignAll(storedFavs.map((e) => Spell.fromJson(e)).toList());
    }
  }

  bool isFavorite(Spell spell) {
    return favoriteSpells.any((element) => element.spell == spell.spell);
  }

  void toggleFavorite(Spell spell) {
    if (isFavorite(spell)) {
      favoriteSpells.removeWhere((element) => element.spell == spell.spell);
      showNotification('Favorit Dihapus', 'Mantra ${spell.spell} dihapus dari daftar favorit!');
    } else {
      favoriteSpells.add(spell);
    }
    saveFavorites();
  }

  void removeFavorite(Spell spell) {
    favoriteSpells.removeWhere((element) => element.spell == spell.spell);
    saveFavorites();
    showNotification('Favorit Dihapus', 'Mantra ${spell.spell} dihapus dari daftar favorit!');
  }

  void saveFavorites() {
    List<Map<String, dynamic>> jsonList = favoriteSpells.map((e) => e.toJson()).toList();
    box.write(_favKey, jsonList);
    favoriteSpells.refresh();
  }

  // Memicu Push Notification Lokal saat ada penghapusan dari daftar favorit
  Future<void> showNotification(String title, String body) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'fav_channel_id',
      'Favorite Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformChannelSpecifics,
    );
  }
}