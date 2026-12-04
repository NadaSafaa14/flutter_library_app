import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_library_app/Providers/Auth_Provider.dart';
import 'package:flutter_library_app/Screens/Home_Screen.dart';
import 'package:flutter_library_app/Screens/Register_Screen.dart';
import 'package:flutter_library_app/Widgets/Custom_Text_Form_Field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.account_circle_rounded,
                size: 140,
                color: Colors.blueAccent,
              ),
              SizedBox(height: 20),
              Text("Login", style: TextStyle(fontSize: 35)),
              Text(
                "Please login to enter",
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              SizedBox(height: 20),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: emailController,
                      icon: Icons.email_outlined,
                      obscure: false,
                      title: "Email",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        } else if (!value.contains("@")) {
                          return "email must contains '@' ";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12),

                    CustomTextFormField(
                      controller: passwordController,
                      icon: Icons.lock_outline_rounded,
                      obscure: !authProvider.isPasswordVisible,
                      title: "Password",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password";
                        } else if (value.length < 6) {
                          return "password must be greater than 6 characters";
                        }
                        return null;
                      },
                      suffixIcon: authProvider.isPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      onSuffixPressed: authProvider.togglePassword,
                    ),

                    SizedBox(height: 25),

                    SizedBox(
                      width: 140,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            await authProvider.LoginData(
                              email: emailController.text,
                              password: passwordController.text,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  authProvider.loginModel?.message ?? " ",
                                ),
                              ),
                            );

                            if (authProvider.loginModel!.statusCode == true) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            }
                          }
                        },

                        child: Text("Login", style: TextStyle(fontSize: 18)),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          elevation: 4,
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterScreen(),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account ? ",
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            "Register",
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
