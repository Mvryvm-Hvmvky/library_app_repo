import 'package:library_app/models/book_model.dart';

class BooksModel {
  final List<BookModel> books;

  BooksModel({required this.books});

  factory BooksModel.fromJson(List json) {
    List<BookModel> temp = json
        .map<BookModel>(
          (book) => BookModel(
            id: book['id'] ?? 0,
            imageUrl: book['imageUrl'],
            title: book['title'] ?? 'Unknown',
            price: book['price'] ?? 0,
            rate: book['rate'] ?? 0,
            author: book['author'] ?? 'Unknown',
            description: book['description'] ?? 'Unknown',
          ),
        )
        .toList();

    return BooksModel(books: temp);
  }
}
