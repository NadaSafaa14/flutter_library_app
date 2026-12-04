import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomListTile extends StatelessWidget {
  const new({super.key, required this.book});

  final dynamic book;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: const Color.fromARGB(255, 245, 245, 245),
      child: ListTile(
        title: Text(book["title"]),
        leading: Image.network(
          book["imageUrl"],
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.image_not_supported_outlined);
          },
        ),
        subtitle: Text(
          "${book["price"]}\$",
          style: TextStyle(color: Colors.green),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.star_rounded, color: Colors.yellow),
            SizedBox(width: 3),
            Text(book["rate"].toString()),
          ],
        ),
      ),
    );
  }
}
