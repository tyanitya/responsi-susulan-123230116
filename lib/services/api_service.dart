import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';
import '../models/spell_model.dart';

class ApiService {
 
  static const String _baseUrl = 'https://legacy--api.herokuapp.com/api/v1';

  
  static Future<List<Book>> fetchBooks() async {
    final response = await http.get(Uri.parse('$_baseUrl/books'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Book.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data buku');
    }
  }

  
  static Future<List<Spell>> fetchSpells() async {
    final response = await http.get(Uri.parse('$_baseUrl/spells'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Spell.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data mantra');
    }
  }
}