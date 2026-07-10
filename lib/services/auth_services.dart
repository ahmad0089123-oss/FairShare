

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //Sign Up User
    Future<UserCredential> signup({
    required String email,
      required String password,
}) async {
      return await _auth.createUserWithEmailAndPassword(email: email,
          password: password,
      );
    }
}