import 'package:flutter/material.dart';
import 'package:library_app/models/book_model.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel book;
  BookDetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Book Details", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: SizedBox(
            height: 300,
            width: 300,
            child: Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    child: Image.network(
                      height: 150,
                      width: 150,
                      book.imageUrl,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.image, size: 70),
                    ),
                  ),
            
                  Text(
                    book.title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                  Text('\$${book.price}'),
                  Text(book.description),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
