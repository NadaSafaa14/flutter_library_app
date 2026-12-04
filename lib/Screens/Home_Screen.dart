import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_library_app/Providers/Book_Provider.dart';
import 'package:flutter_library_app/Screens/Details_Screen.dart';
import 'package:flutter_library_app/Screens/Search_Screen.dart';
import 'package:flutter_library_app/Widgets/Custom_List_Tile.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text("Books", style: TextStyle(fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(),));
          }, icon: Icon(Icons.search)),
          SizedBox(width: 5),
        ],
      ),

      body: Consumer<BookProvider>(
        builder: (context, value, child) {
          if (value.bookModel == null) {
            value.GetBooksData();
            return Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          }
          return ListView.builder(
            itemCount: value.bookModel!.books.length,
            itemBuilder: (context, index) {
              final book = value.bookModel!.books[index];
              return InkWell(
                child: CustomListTile(book: book),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(book: book),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
