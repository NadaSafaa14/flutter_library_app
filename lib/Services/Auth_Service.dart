import 'package:dio/dio.dart';
import 'package:flutter_library_app/Core/Network/API_Constants.dart';
import 'package:flutter_library_app/Models/Auth_Model.dart';

class AuthService {
  static Dio dio = Dio();

  static Register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseURL}Registration/SignUp",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );
      return AuthModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Login({required String email, required String password}) async {
    try {
      Response response = await dio.post(
        "${ApiConstants.baseURL}Registration/SignIn",
        data: {"email": email, "password": password},
      );
      return AuthModel.FromJSON(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
