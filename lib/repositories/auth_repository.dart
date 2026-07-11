//   register()
// login()
// logout()
// changePassword()

//business logic
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:sql_authapp/datasource/db_helper.dart';
import 'package:sql_authapp/model/usermodel.dart';

class AuthRepository {
  final DatabaseHelper _databaseHelper; //di

  AuthRepository({DatabaseHelper? databaseHelper})
    : _databaseHelper = databaseHelper ?? DatabaseHelper.instance;

  Future<bool> register(UserModel user) async {
    //will be usermodel
    final existingUser = await _databaseHelper.getUserByEmail(user.email);

    if (existingUser != null) {
      //means alrdy exist
      return false;
    }

    final hashedPassword = _hashPassword(user.password);

    final newUser = UserModel(
      username: user.username,
      email: user.email,
      password: hashedPassword,
    );

    await _databaseHelper.insertUser(newUser);
    return true;
  }

  Future<UserModel?> login(String email, String password) async {
    final existingUser = await _databaseHelper.getUserByEmail(email);

    if (existingUser == null) {
      return null;
    }

    final hashedPassword = _hashPassword(password);

    if (hashedPassword == existingUser.password) {
      return existingUser;
    }

    return null;
  }

  Future<bool> emailExists(String email) async {
    return await _databaseHelper.getUserByEmail(email) != null;
  }

  Future<UserModel?> getUserByEmail(String email) async {
    return await DatabaseHelper.instance.getUserByEmail(email);
  }

  //to haash the passsword , 1234=>8ancbhvbv456
  String _hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }
}
