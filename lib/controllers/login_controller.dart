import 'dart:convert' as convert;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final temp = GetStorage();

  void login() async {
    try {
      final response = await http.post(
        Uri.parse('http://localhost:8000/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: convert.jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      final responseBody = convert.jsonDecode(response.body);
      if (response.statusCode == 200) {
        final user = responseBody['user'];

        temp.write('username', user['name']);
        temp.write('email', user['email']);
        final token =
            responseBody['access_token'] ??
            responseBody['acess_token'] ??
            user['access_token'] ??
            user['acess_token'];
        temp.write('token', token);

        Get.snackbar(
          "Success",
          "Selamat Datang, ${user['name']}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offNamed('/dashboard');
      } else {
        Get.snackbar(
          "Error",
          "Login Gagal, ${responseBody['message']}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e);
    }
  }
}
