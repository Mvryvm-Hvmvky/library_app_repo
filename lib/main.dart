import 'package:flutter/material.dart';
import 'package:library_app/pages/login_page.dart';
import 'package:library_app/providers/auth_provider.dart';
import 'package:library_app/providers/books_provider.dart';
import 'package:provider/provider.dart';

void main() {
 return runApp(MypApp());
}
class MypApp extends StatelessWidget {
  const MypApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => BooksProvider(),)
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}