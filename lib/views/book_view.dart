import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi_123230064/views/profile_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../controllers/book_controller.dart';
import '../models/book_model.dart';
import 'book_detail_view.dart';
import 'login_view.dart';
import 'spell_view.dart';

class BookView extends StatelessWidget {
  BookView({super.key});

  final BookController controller =
      Get.put(BookController());

  Future<void> logout() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove('isLogin');

    Get.offAll(() => LoginView());

    Future.delayed(
      const Duration(milliseconds: 300),
      () {
        Get.snackbar(
          "Success!",
          "Logged out Successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F2FA),

      appBar: AppBar(
        title: const Text("Harry Potter Book Galery"),

        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => ProfileView());
            },
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.bookList.length,

                itemBuilder: (context, index) {
                  BookModel book =
                      controller.bookList[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),

                    child: Card(
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),

                          child: Image.network(
                            book.cover ?? '',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,

                            errorBuilder:
                                (context, error, stackTrace) {
                              return const Icon(Icons.person);
                            },
                          ),
                        ),

                        title: Text(
                          book.title ?? '-',
                        ),

                        subtitle: Text(
                          book.releaseDate ?? '-',
                        ),

                        onTap: () {
                          Get.to(
                            () => DetailBookView(
                              book: book,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => SpellView());
                  },

                  child: const Text("Spells"),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}