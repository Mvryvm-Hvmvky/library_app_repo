import 'package:flutter/material.dart';
import 'package:library_app/models/auth_model.dart';
import 'package:library_app/services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? loginModel;
  AuthModel? signupModel;

  Future<void> login({required String email, required String password}) async {
    loginModel = await AuthServices.login(email: email, password: password);
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    signupModel = await AuthServices.signUp(
      name: name,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
  }
}