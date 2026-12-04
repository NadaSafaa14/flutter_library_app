import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_library_app/Providers/Auth_Provider.dart';
import 'package:flutter_library_app/Screens/Login_Screen.dart';
import 'package:flutter_library_app/Widgets/Custom_Text_Form_Field.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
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
              Text("Register", style: TextStyle(fontSize: 35)),
              Text(
                "Please create an account",
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              SizedBox(height: 20),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: nameController,
                      icon: Icons.person_outline_rounded,
                      obscure: false,
                      title: "Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your name";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12),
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
                      controller: phoneController,
                      icon: Icons.phone_outlined,
                      obscure: false,
                      title: "Phone",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your phone";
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
                      width: 150,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            await authProvider.RegisterData(
                              name: nameController.text,
                              email: emailController.text,
                              phone: phoneController.text,
                              password: passwordController.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  authProvider.registerModel?.message ?? " ",
                                ),
                              ),
                            );

                            if (authProvider.registerModel?.statusCode ==
                                true) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            }
                          }
                        },
                        child: Text("Register", style: TextStyle(fontSize: 18)),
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
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account ? ",
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            "Login",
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
