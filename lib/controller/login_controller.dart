// ignore_for_file: unused_import

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pizza_and_more/model/user_model.dart';
import 'package:pizza_and_more/config/api_config.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

String getBaseUrl() {
  if (kIsWeb) {
    return 'http://192.168.1.10/pizza_and_more/backend/api/'; 
  } else if (Platform.isAndroid) {
    return 'http://10.0.2.2/pizza_and_more/backend/api/';
  } else {
    return 'http://localhost/pizza_and_more/backend/api/';
  }
}

class LoginController extends GetxController {
  final _storage = GetStorage();
  
  // Observable form fields
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool rememberMe = false.obs;

  // Observable for status messages
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;

  // User session
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    // Check for existing session
    final userData = _storage.read('user');
    if (userData != null) {
      try {
        currentUser.value = UserModel.fromJson(userData);
        Get.offAllNamed('/Homescreen');
      } catch (e) {
        print('Error loading user data: $e');
        _storage.remove('user');
      }
    }
  }

  @override
  void onClose() {
    // Clean up resources
    email.value = '';
    password.value = '';
    errorMessage.value = '';
    successMessage.value = '';
    super.onClose();
  }

  Future<String> tryLoginApi(List<String> urls, Map<String, String> requestBody) async {
    for (final url in urls) {
      try {
        print('Trying login API URL: $url');
        final response = await http.post(
          Uri.parse(url),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode(requestBody),
        );
        if (response.statusCode == 200 || response.statusCode == 401 || response.statusCode == 400) {
          return response.body;
        }
      } catch (e) {
        print('Failed to connect to $url: $e');
      }
    }
    throw Exception('All login API URLs failed to connect.');
  }

  // Login function
  Future<void> loginUser() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';
      print('Attempting login with email: ${email.value}');
      print('Email validation result: ${GetUtils.isEmail(email.value)}');
      if (email.value.isEmpty || password.value.isEmpty) {
        errorMessage.value = 'Please fill in all fields';
        isLoading.value = false;
        return;
      }
      if (!GetUtils.isEmail(email.value)) {
        errorMessage.value = 'Please enter a valid email address';
        isLoading.value = false;
        return;
      }
      final requestBody = {
        'email': email.value.trim(),
        'password': password.value,
      };
      print('Sending request with body: $requestBody');
      // List of possible base URLs to try
      final urls = [
        '${getBaseUrl()}login.php',
        'http://localhost/pizza_and_more/backend/api/login.php',
        'http://10.0.2.2/pizza_and_more/backend/api/login.php',
      ];
      String responseBody = await tryLoginApi(urls, requestBody);
      print('Login API response: $responseBody');
      final response = http.Response(responseBody, 200);

      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          
          if (data['status'] == 'success' && data['user'] != null) {
            currentUser.value = UserModel.fromJson(data['user']);
            // Always save user data to storage for profile access
            _storage.write('user', data['user']);
            successMessage.value = 'Login successful!';
            // Add a small delay to show the success message
            await Future.delayed(const Duration(milliseconds: 500));
            Get.offAllNamed('/Homescreen');
          } else {
            errorMessage.value = data['message'] ?? 'Invalid response from server';
          }
        } catch (e) {
          print('Error parsing response: $e');
          errorMessage.value = 'Invalid response format from server';
        }
      } else {
        try {
          final errorData = jsonDecode(response.body);
          errorMessage.value = errorData['message'] ?? 'Server error occurred';
        } catch (e) {
          errorMessage.value = 'Server error occurred';
        }
      }
    } catch (e) {
      print('Login Error: $e');
      errorMessage.value = 'Network error: Unable to connect to the backend. Please check your server, IP address, and network.';
    } finally {
      isLoading.value = false;
    }
  }

  void clearForm() {
    email.value = '';
    password.value = '';
  }

  void logout() {
    currentUser.value = null;
    _storage.remove('user');
    Get.offAllNamed('/');
  }
}
