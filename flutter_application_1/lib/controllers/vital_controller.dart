import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VitalController extends GetxController {
  static const String baseUrl = "http://pemob-uas-production.up.railway.app";
  
  var isLoading = false.obs;
  var selectedDate = DateTime.now().obs;

  Future<void> saveVital({
    required String userId,
    required int categoryId,
    required String value,
    required String note,
  }) async {
    if (value.isEmpty) {
      Get.snackbar(
        "Error",
        "Value tidak boleh kosong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
      return;
    }

    isLoading.value = true;

    try {
      final url = Uri.parse("$baseUrl/vital/create");
      
      final res = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": userId,
          "category_id": categoryId,
          "value": value,
          "note": note,
          "log_date": selectedDate.value.toString().substring(0, 10),
        }),
      );

      isLoading.value = false;

      if (res.statusCode == 200 || res.statusCode == 201) {
        Get.snackbar(
          "Sukses",
          "Data vital berhasil disimpan",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
        Get.back(result: true); // Return true to indicate success
      } else {
        Get.snackbar(
          "Error",
          "Gagal menyimpan data",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Terjadi kesalahan: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  void updateDate(DateTime date) {
    selectedDate.value = date;
  }
}
