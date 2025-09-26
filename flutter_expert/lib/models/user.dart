// === models/user.dart ===

class User {
  final String username;
  final String password;
  final String? token;

  User({
    required this.username,
    required this.password,
    this.token,
  });

  Map<String, String> toJson() => {
        'username': username,
        'password': password,
      };
}