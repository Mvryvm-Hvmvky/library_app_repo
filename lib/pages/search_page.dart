//on change in text field

import 'package:flutter/material.dart';
import 'package:library_app/providers/books_provider.dart';
import 'package:library_app/widgets/custom_book_card.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  final searchController = TextEditingController();

  SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Screen", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) => context.read<BooksProvider>().search(
                text: searchController.text,
              ),
              controller: searchController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                label: Text("Search..."),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Consumer<BooksProvider>(
            builder: (context, value, child) {
              if (value.searchResult == null) {
                value.search(text: searchController.text);
                return Center(child: CircularProgressIndicator());
              } else if (value.searchResult!.books.isEmpty) {
                return Center(
                  child: Text(
                    "No Books to Show",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: value.searchResult?.books.length ?? 0,
                    itemBuilder: (context, index) {
                      var book = value.searchResult!.books[index];
                      return CustomBookCard(book: book);
                    },
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
