import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../repository/auth_repository.dart';

class AuthController extends GetxController {

  final AuthRepository _authRepository = AuthRepository();

  // Loading State
  RxBool isLoading = false.obs;

  // Register User
  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {

    try {

      isLoading.value = true;

      await _authRepository.registerUser(
        name: name,
        email: email,
        password: password,
      );

      isLoading.value = false;

      Get.snackbar(
        "Success",
        "Account Created Successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigation will be added later
      // Get.offAll(() => HomeScreen());

    }

    catch (e) {

      isLoading.value = false;

      Get.snackbar(
        "Registration Failed",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

    }

  }

}