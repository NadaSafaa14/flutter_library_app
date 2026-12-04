class AuthModel {
  String message ;
  bool statusCode ;

  AuthModel({required this.message , required this.statusCode});

  factory AuthModel.FromJSON(Map<String,dynamic> json)
  {
    return AuthModel(message: json["message"], statusCode: json["statusCode"]);
  }
}