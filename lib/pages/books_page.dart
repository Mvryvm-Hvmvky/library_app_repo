import 'package:flutter/material.dart';
import 'package:library_app/pages/search_page.dart';
import 'package:library_app/providers/books_provider.dart';
import 'package:library_app/widgets/custom_book_card.dart';
import 'package:provider/provider.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(context),
      body: Consumer<BooksProvider>(
        builder: (context, value, child) {
          if (value.booksModel == null) {
            value.getAllBooks();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: value.booksModel?.books.length ?? 0,
              itemBuilder: (context, index) {
                var book = value.booksModel!.books[index];
                return CustomBookCard(book: book);
              },
            );
          }
        },
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      title: Text(
        "Book Store",
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
      backgroundColor: Colors.black,
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SearchPage()),
          ),
          icon: Icon(Icons.search, color: Colors.white),
        ),
      ),
    );
  }
}
