class RegisterRequestModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String language;

  RegisterRequestModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.language = 'ar',
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "phone": phone,
    "password": password,
    "language": language,
  };
}
