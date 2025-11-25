import 'package:flutter/material.dart';
import 'package:library_app/models/books_model.dart';
import 'package:library_app/services/books_service.dart';

class BooksProvider extends ChangeNotifier {
  BooksModel? booksModel;
  BooksModel? searchResult;
  Future<void> getAllBooks() async {
    booksModel = await BooksService.getAllBooks();
    notifyListeners();
  }

  Future search({required String text}) async {
    if (text.isNotEmpty) {
      searchResult = await BooksService.search(text);
      notifyListeners();
    }
  }
}
