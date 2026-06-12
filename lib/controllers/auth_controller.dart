import 'package:flutter/material.dart'; // <--- TAMBAHKAN BARIS INI
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final box = GetStorage();
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = box.read<String>('username') ?? '';
  }

  bool login(String user, String pass) {
    box.erase();
    if (user.trim().length < 5) {
      Get.snackbar(
        'Eror', 
        'Username minimal harus 5 karakter', 
        backgroundColor: Colors.red, 
        colorText: Colors.white
      );
      return false;
    }
    if (pass != '123230116') {
      Get.snackbar(
        'Eror', 
        'Password salah! Gunakan NIM Anda', 
        backgroundColor: Colors.red, 
        colorText: Colors.white
      );
      return false;
    }

    box.write('username', user.trim());
    username.value = user.trim();
    Get.offAllNamed('/books');
    return true;
  }

  void logout() async {
    await box.erase();
    username.value = '';
    Get.offAllNamed('/');
  }
}