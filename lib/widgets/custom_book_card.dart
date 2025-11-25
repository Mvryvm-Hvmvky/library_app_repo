import 'package:flutter/material.dart';
import 'package:library_app/models/book_model.dart';
import 'package:library_app/pages/book_details_page.dart';

class CustomBookCard extends StatelessWidget {
  const CustomBookCard({
    super.key,
    required this.book,
  });

  final BookModel book;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => BookDetailsPage(book: book,),)),
      child: Card(
        child: ListTile(
          leading: Expanded(
            child: Image.network(
              book.imageUrl,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.image),
            ),
          ),
          title: Text(
            book.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text('\$${book.price}'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Colors.yellow),
              Text('${book.rate}'),
            ],
          ),
        ),
      ),
    );
  }
}
