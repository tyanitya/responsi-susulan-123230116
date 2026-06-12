import 'package:get/get.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';

class BookController extends GetxController {
  var isLoading = true.obs;
  var booksList = <Book>[].obs;

  @override
  void onInit() {
    getBooks();
    super.onInit();
  }

  void getBooks() async {
    try {
      isLoading(true);
      var books = await ApiService.fetchBooks();
      booksList.assignAll(books);
    } finally {
      isLoading(false);
    }
  }
}