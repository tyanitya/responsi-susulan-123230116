import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../main.dart';

class SpellController extends GetxController {
  var isLoading = true.obs;
  var spellList = <Spell>[].obs;
  
  // Menggunakan RxList agar Obx di view bisa mendengarkan perubahan data
  var favoriteList = <Spell>[].obs;
  final box = GetStorage();
  
  String get currentUsername => box.read<String>('username') ?? 'default_user';

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    loadFavorites();
  }

  void fetchSpells() async {
    try {
      isLoading(true);
      var spells = await ApiService.fetchSpells();
      spellList.assignAll(spells);
    } catch (e) {
      Get.snackbar('Eror', 'Gagal mengambil data mantra', backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  void loadFavorites() {
    var saved = box.read<List<dynamic>>('fav_spells_$currentUsername') ?? [];
    var loadedSpells = saved.map((item) => Spell.fromJson(Map<String, dynamic>.from(item))).toList();
    favoriteList.assignAll(loadedSpells);
  }

  void toggleFavorite(Spell spellObj) {
    // Cari tahu apakah mantra ini sudah ada di favorit atau belum
    int index = favoriteList.indexWhere((element) => element.spell == spellObj.spell);
    
    if (index != -1) {
      favoriteList.removeAt(index);
      _showNotification(spellObj.spell); // Notifikasi hapus favorit
    } else {
      favoriteList.add(spellObj);
    }
    
    // CRITICAL FIX: Memaksa RxList memperbarui state Obx di SpellsView secara instan
    favoriteList.refresh();
    
    // Simpan ke GetStorage
    var jsonList = favoriteList.map((element) => element.toJson()).toList();
    box.write('fav_spells_$currentUsername', jsonList);
  }

  // Fungsi cek status yang sensitif terhadap perubahan reactive list
  bool isFavorite(String spellName) {
    return favoriteList.any((element) => element.spell == spellName);
  }

  Future<void> _showNotification(String spellName) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'del_ch', 'Hapus Favorit', importance: Importance.max, priority: Priority.high,
    );
    await flutterLocalNotificationsPlugin.show(
      0, 'Favorite Spell Dihapus', 'Mantra "$spellName" telah dikeluarkan dari list favorit.',
      const NotificationDetails(android: androidDetails),
    );
  }
}