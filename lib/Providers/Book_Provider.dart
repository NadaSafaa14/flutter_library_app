import 'package:flutter/foundation.dart';
import 'package:flutter_library_app/Models/Book_Model.dart';
import 'package:flutter_library_app/Services/Book_Service.dart';

class BookProvider extends ChangeNotifier {
  BookModel? bookModel;
  BookModel? searchModel;

  GetBooksData() async {
    bookModel = await BookService.GetBooks();
    notifyListeners();
  }

  SearchBooksData({required String query}) async
  {
    searchModel = await BookService.SearchBooks(query: query);
    notifyListeners();
  }

    ClearSearchModel() 
  {
    searchModel = null;
    notifyListeners();
  }
}
