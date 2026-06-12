import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'views/login_view.dart';
import 'views/books_view.dart';
import 'views/spells_view.dart';
import 'views/favorite_spell_view.dart';
import 'views/profile_view.dart';
import 'controllers/auth_controller.dart';
import 'views/detail_books_view.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  // Inisialisasi AuthController di awal agar mengecek status login dengan benar
  Get.put(AuthController());

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  const InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final String? loggedInUser = box.read<String>('username');
    
    // Logika routing yang ketat: jika session kosong, wajib ke halaman login ('/')
    final String initialRoute = (loggedInUser != null && loggedInUser.trim().isNotEmpty) ? '/books' : '/';

    return GetMaterialApp(
      title: 'Harry Potter Responsi',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: initialRoute,
      getPages: [
        GetPage(name: '/', page: () => LoginView()),
        GetPage(name: '/books', page: () => const BooksView()),
        GetPage(name: '/spells', page: () => const SpellsView()),
        GetPage(name: '/favorites', page: () => const FavoriteSpellView()),
        GetPage(name: '/profile', page: () => const ProfileView()),
        GetPage(name: '/detail', page: () => const DetailBooksView()),
      ],
    );
  }
}