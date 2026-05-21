import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/book_model.dart';

class BookController extends GetxController {
  var bookList = <BookModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchBooks();
    super.onInit();
  }

  Future<void> fetchBooks() async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse(
          'https://potterapi-fedeperin.vercel.app/en/books',
        ),
      );

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);

        bookList.value =
            data.map((e) => BookModel.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}