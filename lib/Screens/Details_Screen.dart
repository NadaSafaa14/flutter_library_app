import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DetailsScreen extends StatelessWidget {
  final book;
  DetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Text("Book Details"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          color: const Color.fromARGB(255, 229, 229, 229),
          elevation: 6,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 25, 25, 10),
                child: Image.network(book["imageUrl"]),
              ),

              Text(book["title"], style: TextStyle(fontSize: 25)),
              Text(
                "Written by : ${book["author"]}",
                style: TextStyle(
                  color: const Color.fromARGB(255, 108, 108, 108),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "${book["price"]}\$",
                  style: TextStyle(color: Colors.green, fontSize: 20),
                ),
              ),

              Container(
                color: const Color.fromARGB(255, 192, 191, 191),
                width: 330,
                height: 1.5,
              ),

              Text(
                "Description",
                style: TextStyle(
                  fontSize: 17,
                  color: const Color.fromARGB(255, 126, 126, 126),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                child: Text(
                  book["description"],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 105, 105, 105),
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
