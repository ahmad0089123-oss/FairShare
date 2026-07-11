import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthRepository {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // -----------------------------
  // Register User
  // -----------------------------
  Future<UserModel> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {

    UserCredential userCredential =
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    String uid = userCredential.user!.uid;

    UserModel user = UserModel(
      uid: uid,
      name: name,
      email: email,
      createdAt: DateTime.now(),
    );

    await _firestore
        .collection('users')
        .doc(uid)
        .set(user.toMap());

    return user;
  }

  // -----------------------------
  // Login User
  // -----------------------------
  Future<User> loginUser({
    required String email,
    required String password,
  }) async {

    UserCredential userCredential =
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return userCredential.user!;
  }

}