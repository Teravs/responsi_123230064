import 'package:flutter/material.dart';

import '../models/book_model.dart';

class DetailBookView extends StatelessWidget {
  final BookModel book;

  const DetailBookView({
    super.key,
    required this.book,
  });

  Widget item(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(value.toString()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title ?? '-'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                book.cover ?? '',
                height: 300,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.person,
                    size: 150,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            item("Original Title : ", book.originalTitle),
            item("Release Date : ", book.releaseDate),
            item("Total Page : ", book.pages),
            item("", book.description),
          ],
        ),
      ),
    );
  }
}