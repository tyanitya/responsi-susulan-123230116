import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final box = GetStorage();
  
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username tidak boleh kosong';
    }
    if (value.length < 5) {
      return 'Username memiliki minimal panjang 5 karakter';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password (NIM) tidak boleh kosong';
    }
    return null;
  }

  void login() {
    if (formKey.currentState!.validate()) {
     
      box.write('username', usernameController.text.trim());
      
      Get.offAllNamed('/books');
    }
  }

  void logout() {
    box.remove('username'); 
    Get.offAllNamed('/');
  }

  String getLoggedInUser() {
    return box.read('username') ?? 'Guest';
  }
}