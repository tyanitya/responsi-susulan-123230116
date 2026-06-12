import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/book_model.dart';

class BookController extends GetxController {
  var isLoading = true.obs;
  var bookList = <Book>[].obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  void fetchBooks() async {
    try {
      isLoading(true);
      errorMessage('');
      var books = await ApiService.fetchBooks();
      if (books.isNotEmpty) {
        bookList.assignAll(books);
      }
    } catch (e) {
      errorMessage('Gagal memuat data buku: $e');
    } finally {
      isLoading(false);
    }
  }
}