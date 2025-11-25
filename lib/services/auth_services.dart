import 'package:dio/dio.dart';
import 'package:library_app/models/auth_model.dart';

class AuthServices {
  static Dio dio = Dio();
  static const _baseUrl =
      'https://librarysystemflutterteam.runasp.net/api/Registration';
      
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "$_baseUrl/SignIn",
        data: {"email": email, "password": password},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }

  static Future<AuthModel> signUp({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      Response response = await dio.post(
        "$_baseUrl/SignUp",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phoneNumber": phoneNumber,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }
}
