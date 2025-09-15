// ignore_for_file: unused_import

import 'package:get/get.dart';
import '../config/api_config.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignUpController extends GetxController {
  
  // Observable form fields
  final RxString firstName = ''.obs;
  final RxString secondName = ''.obs;
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxString phoneNumber = ''.obs;
  final RxString address = ''.obs;
  final RxBool isLoading = false.obs;

  // Observable for status messages
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;

  // Backend registration function
  Future<void> registerUser() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      // Validate fields
      if (firstName.value.isEmpty || secondName.value.isEmpty) {
        errorMessage.value = "First and Second Name are required.";
        return;
      }

      if (!GetUtils.isEmail(email.value)) {
        errorMessage.value = "Please enter a valid email address.";
        return;
      }

      if (password.value.isEmpty || password.value.length < 6) {
        errorMessage.value = "Password must be at least 6 characters.";
        return;
      }

      if (password.value != confirmPassword.value) {
        errorMessage.value = "Passwords do not match.";
        return;
      }

      // Create user model
      final user = {
        'firstName': firstName.value,
        'secondName': secondName.value,
        'email': email.value,
        'password': password.value,
      };

      // Make the request
      final response = await http.post(
        Uri.parse('http://localhost/security_application/backend/api/signup.php'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(user),
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
          successMessage.value = "Registration successful!";
          clearForm();
          // Navigate to login page after successful registration
          Get.offAllNamed('/');
        } else {
          errorMessage.value = responseData['message'] ?? "Registration failed. Please try again.";
        }
      } else if (response.statusCode == 400) {
        final errorData = jsonDecode(response.body);
        errorMessage.value = errorData['message'] ?? "Invalid input data. Please check your information.";
      } else if (response.statusCode == 503) {
        errorMessage.value = "Service unavailable. Please try again later.";
      } else {
        errorMessage.value = "An unexpected error occurred. Please try again.";
      }
    } catch (e) {
      print('Error during registration: $e');
      errorMessage.value = "Network error. Please check your connection.";
    } finally {
      isLoading.value = false;
    }
  }

  void clearForm() {
    firstName.value = '';
    secondName.value = '';
    email.value = '';
    password.value = '';
    confirmPassword.value = '';
    phoneNumber.value = '';
    address.value = '';
  }
}
