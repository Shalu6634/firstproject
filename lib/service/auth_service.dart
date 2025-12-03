
// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   // SIGNUP
//   Future<String?> signup(String email, String password) async {
//     try {
//       await _auth.createUserWithEmailAndPassword(
//         email: email.trim(),
//         password: password.trim(),
//       );
//       return "success";
//     } on FirebaseAuthException catch (e) {
//       return e.message;
//     }
//   }
//
//   // LOGIN
//   Future<String?> login(String email, String password) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email.trim(),
//         password: password.trim(),
//       );
//       return "success";
//     } on FirebaseAuthException catch (e) {
//       return e.message;
//     }
//   }
//
//   // LOGOUT
//   Future<void> logout() async {
//     await _auth.signOut();
//   }
//
//   // GET CURRENT USER
//   User? get currentUser => _auth.currentUser;
// }

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
    final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> signUp(String email, String password) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return "success";
  }

  Future<String> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
    return "success";
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? getUser()
  {
    return _auth.currentUser;
  }
}
