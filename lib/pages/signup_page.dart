import 'package:flutter/material.dart';
import 'package:library_app/pages/books_page.dart';
import 'package:library_app/pages/login_page.dart';
import 'package:library_app/providers/auth_provider.dart';
import 'package:library_app/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Container(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomFormField(
                      fieldController: nameController,
                      fieldName: "Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Name field can't be empty";
                        } else {
                          return null;
                        }
                      },
                      icon: Icons.person,
                    ),
                    CustomFormField(
                      fieldController: phoneNumberController,
                      fieldName: "Phone number",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Phone number field can't be empty";
                        } else {
                          return null;
                        }
                      },
                      icon: Icons.phone,
                    ),
                    CustomFormField(
                      fieldController: emailController,
                      fieldName: "Email",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email field can't be empty";
                        } else if (!value.contains('@')) {
                          return "Email must contain '@'";
                        } else {
                          return null;
                        }
                      },
                      icon: Icons.email,
                    ),
                    CustomFormField(
                      fieldController: passwordController,
                      fieldName: "Password",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email can't be empty";
                        } else if (value.length < 8) {
                          return "Password must be at least 8 characters long";
                        } else {
                          return null;
                        }
                      },
                      icon: Icons.password,
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var authProvider = context.read<AuthProvider>();

                    await authProvider.signUp(
                      name: nameController.text,
                      email: emailController.text,
                      password: passwordController.text,
                      phoneNumber: phoneNumberController.text,
                    );

                    if (authProvider.signupModel!.statusCode) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.green,
                          content: Text(authProvider.signupModel!.message),
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BooksPage()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 4),
                          backgroundColor: Colors.red,
                          content: Text(authProvider.signupModel!.message),
                        ),
                      );
                    }
                  }
                },
                child: Text("Sign Up", style: TextStyle(color: Colors.black)),
              ),
              SizedBox(height: 20),
              TextButton(
                style: TextButton.styleFrom(overlayColor: Colors.transparent),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                ),

                child: Text(
                  "Already have an account? Login",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 10, 90, 156),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color.fromARGB(255, 10, 90, 156),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
