import 'dart:convert' as convert;

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class AccountController extends GetxController {
  final GetStorage _storage = GetStorage();
  final profile = Rxn<Map<String, dynamic>>();
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    if (isLoading.value) return;

    final token = _storage.read<String>('token');
    if (token == null || token.isEmpty) {
      errorMessage.value = 'Token tidak ditemukan. Silakan login kembali.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/user'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final decoded = convert.jsonDecode(response.body);
      if (response.statusCode != 200) {
        final message = decoded is Map<String, dynamic>
            ? decoded['message']?.toString()
            : null;
        errorMessage.value =
            message ?? 'Gagal memuat profil (${response.statusCode})';
        return;
      }

      if (decoded is! Map<String, dynamic>) {
        errorMessage.value = 'Format data profil dari API tidak valid.';
        return;
      }

      final userData = decoded['user'] ?? decoded['data'] ?? decoded;
      if (userData is! Map) {
        errorMessage.value = 'Data pengguna tidak ditemukan pada respons API.';
        return;
      }

      profile.value = Map<String, dynamic>.from(userData);
    } catch (e) {
      errorMessage.value = 'Tidak dapat memuat profil: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
