import 'package:dio/dio.dart';
import 'package:flutter_library_app/Core/Network/API_Constants.dart';
import 'package:flutter_library_app/Models/Book_Model.dart';

class BookService {
  static Dio dio = Dio();

  static GetBooks() async {
    try {
      Response response = await dio.get("${ApiConstants.baseURL}Book/GetBooks");

      return BookModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static SearchBooks({required String query}) async {
    try {
      Response response = await dio.get(
        "${ApiConstants.baseURL}Book/GetBookByName?Bookname=$query",
      );

      return BookModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
