class UserModel {
  final int? id;
  final String username;
  final String email;
  final String password;

  UserModel({
    this.id,
    required this.username,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    final map = {'username': username, 'email': email, 'password': password};

    if (id != null) {
      map['id'] = id.toString();
    }

    return map;
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int?,
      username: map['username'],
      email: map['email'],
      password: map['password'],
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, username: $username, email: $email)';
  }
}
