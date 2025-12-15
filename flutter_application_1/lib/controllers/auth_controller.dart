import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user_model.dart';

class AuthController extends GetxController {
  static const String baseUrl = "http://pemob-uas-production.up.railway.app";
  
  var isLoading = false.obs;
  var currentUser = Rxn<UserModel>();
  
  // Login
  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Email dan password harus diisi",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    isLoading.value = true;

    try {
      final url = Uri.parse("$baseUrl/auth/login");
      
      final res = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email.trim(),
          "password": password,
        }),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception("Koneksi timeout. Server tidak merespon.");
        },
      );

      isLoading.value = false;

      print("Status Code: ${res.statusCode}");
      print("Response Body: ${res.body}");

      if (res.body.isEmpty) {
        Get.snackbar(
          "Error",
          "Server tidak mengembalikan response yang valid",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
        return;
      }

      if (res.body.trim().startsWith('<') || res.body.trim().startsWith('<!DOCTYPE')) {
        Get.snackbar(
          "Error",
          "Server mengembalikan HTML, bukan JSON. Periksa URL endpoint",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
        return;
      }

      final data = jsonDecode(res.body);

      if (res.statusCode == 200 && data["success"] == true) {
        currentUser.value = UserModel.fromJson(data["user"]);
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          "Login Gagal",
          data["message"] ?? "Login gagal",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } on FormatException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Format response tidak valid. Server mungkin error atau endpoint salah.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      print("FormatException: $e");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Terjadi kesalahan: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      print("Error: $e");
    }
  }

  // Register
  Future<void> register(String name, String email, String password, String confirmPassword) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar(
        "Error",
        "Semua field harus diisi",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    if (!email.contains('@')) {
      Get.snackbar(
        "Error",
        "Format email tidak valid",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    if (password.length < 6) {
      Get.snackbar(
        "Error",
        "Password minimal 6 karakter",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        "Error",
        "Password tidak cocok",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    isLoading.value = true;

    try {
      final url = Uri.parse("$baseUrl/auth/register");
      
      final res = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name.trim(),
          "email": email.trim(),
          "password": password,
        }),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception("Koneksi timeout. Server tidak merespon.");
        },
      );

      isLoading.value = false;

      print("Status Code: ${res.statusCode}");
      print("Response Body: ${res.body}");

      if (res.body.isEmpty) {
        Get.snackbar(
          "Error",
          "Server tidak mengembalikan response yang valid",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
        return;
      }

      if (res.body.trim().startsWith('<') || res.body.trim().startsWith('<!DOCTYPE')) {
        Get.snackbar(
          "Error",
          "Server mengembalikan HTML, bukan JSON. Periksa URL endpoint",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
        return;
      }

      final data = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
        Get.snackbar(
          "Sukses",
          data["message"] ?? "Registrasi berhasil! Silakan login",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
        Get.offAllNamed('/login');
      } else {
        Get.snackbar(
          "Registrasi Gagal",
          data["message"] ?? "Registrasi gagal",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } on FormatException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Format response tidak valid. Server mungkin error atau endpoint salah.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      print("FormatException: $e");
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Terjadi kesalahan: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      print("Error: $e");
    }
  }

  // Logout
  void logout() {
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}
