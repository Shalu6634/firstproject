import 'package:flutter/material.dart';

import '../service/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _service = AuthService();

  String? userEmail;


  Future<String?> login(String pass,String email)
  async {
    String result = await _service.signIn(email, pass);
    if(result =="success")
      {
        userEmail = _service.getUser()?.email;
        notifyListeners();
      }
    return result;
  }

  Future<String?> createAcc(String pass,String email)
  async {
    String result  = await _service.signUp(email, pass);
    if(result =="success")
      {
        userEmail = _service.getUser()?.email;
        notifyListeners();
      }
    return result;
  }


  Future<void> logout()
  async {
    await _service.logout();
    userEmail = null;
    notifyListeners();
  }

}
