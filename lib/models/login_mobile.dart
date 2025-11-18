class LoginModel {
    bool status;
    String message;
    String token;

    LoginModel({
        required this.status,
        required this.message,
        required this.token,
    });

    factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"],
        message: json["message"],
        token: json["token"],
    );
}