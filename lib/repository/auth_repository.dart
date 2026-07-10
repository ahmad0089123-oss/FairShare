import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthRepository {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Register User
  Future<UserModel> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {

    // Create user in Firebase Authentication
    UserCredential userCredential =
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Get generated UID
    String uid = userCredential.user!.uid;

    // Create UserModel
    UserModel user = UserModel(
      uid: uid,
      name: name,
      email: email,
      createdAt: DateTime.now(),
    );

    // Save user in Firestore
    await _firestore
        .collection('users')
        .doc(uid)
        .set(user.toMap());

    return user;
  }
}