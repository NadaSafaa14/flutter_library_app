import 'package:flutter/material.dart';
import 'package:flutter_library_app/Core/Cache/Cache_Helper.dart';
import 'package:flutter_library_app/Providers/Auth_Provider.dart';
import 'package:flutter_library_app/Providers/Book_Provider.dart';
import 'package:flutter_library_app/Screens/Login_Screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CacheHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => BookProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Library App",
        home: LoginScreen(),
      ),
    );
  }
}
