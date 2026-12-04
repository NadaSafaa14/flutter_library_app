import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_library_app/Providers/Book_Provider.dart';
import 'package:flutter_library_app/Widgets/Custom_List_Tile.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text("Search Books"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              cursorColor: Colors.blueAccent,
              decoration: InputDecoration(
                floatingLabelStyle: TextStyle(color: Colors.blueAccent),
                prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
                label: Text(
                  "Search a book",
                  style: TextStyle(color: Colors.blueAccent),
                ),
                hint: Text(
                  "Type a keyword to search",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                  Provider.of<BookProvider>(
                    context,
                    listen: false,
                  ).ClearSearchModel();
                } else {
                  Provider.of<BookProvider>(
                    context,
                    listen: false,
                  ).SearchBooksData(query: value);
                }
              },
            ),
            Expanded(
              child: Consumer<BookProvider>(
                builder: (context, value, child) {
                  if (value.searchModel == null) {
                    return Center(
                      child: Text("Type a keyword to search books"),
                    );
                  }
                  return ListView.builder(
                    itemCount: value.searchModel!.books.length,
                    itemBuilder: (context, index) {
                      final book = value.searchModel!.books[index];

                      return CustomListTile(book: book);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
