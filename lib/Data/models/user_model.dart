class UserModel {
  final String id;
  final String email;
  final String name;
  final List<String> roles;
  final String language;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.roles,
    required this.language,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
      language: json['language'] ?? 'ar',
    );
  }
}
