import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';
import '../models/spell_model.dart';

class ApiService {
  // Base URL API Potter Vercel resmi
  static const String _baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  /// Fungsi untuk mengambil data Buku
  static Future<List<Book>> fetchBooks() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/books'));

      if (response.statusCode == 200) {
        // Dekode response body menjadi List JSON
        final List<dynamic> data = json.decode(response.body);
        
        // Memetakan list JSON menjadi objek List<Book> menggunakan factory model
        return data.map((jsonItem) => Book.fromJson(jsonItem)).toList();
      } else {
        throw Exception('Gagal memuat data dari server (Status: ${response.statusCode})');
      }
    } catch (e) {
      // Melempar eror agar bisa ditangkap oleh errorMessage di BookController
      throw Exception('Gagal mengambil data buku: $e');
    }
  }

  /// Fungsi untuk mengambil data Mantra (Spells)
  static Future<List<Spell>> fetchSpells() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/spells'));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        
        // Memetakan list JSON menjadi objek List<Spell> memakai field .spell terbaru
        return data.map((jsonItem) => Spell.fromJson(jsonItem)).toList();
      } else {
        throw Exception('Gagal memuat data mantra dari server (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Gagal mengambil data mantra: $e');
    }
  }
}