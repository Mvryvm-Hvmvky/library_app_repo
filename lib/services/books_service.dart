import 'package:dio/dio.dart';
import 'package:library_app/models/books_model.dart';

class BooksService {
  static Dio dio = Dio();
  static const String _baseUrl =
      'https://librarysystemflutterteam.runasp.net/api/Book';
  static Future<BooksModel> getAllBooks() async {
    try {
      Response response = await dio.get('$_baseUrl/GetBooks');
      return BooksModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }

  static Future<BooksModel> search(String text) async {
    try {
      Response response = await dio.get(
        '$_baseUrl/GetBookByName?Bookname=$text',
      );
      return BooksModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }
}
