import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/category_model.dart';
import '../models/chart_data_model.dart';

class DashboardController extends GetxController {
  static const String baseUrl = "http://pemob-uas-production.up.railway.app";
  
  var categories = <CategoryModel>[].obs;
  var chartData = <ChartDataModel>[].obs;
  var isLoadingCategories = true.obs;
  var isLoadingChart = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      isLoadingCategories.value = true;
      final url = Uri.parse("$baseUrl/vital/categories");
      final res = await http.get(url);
      
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        categories.value = data.map((json) => CategoryModel.fromJson(json)).toList();
        
        // Load chart data for first category if available
        if (categories.isNotEmpty) {
          // You'll need to pass userId here, get it from AuthController
          // loadChartData(userId, categories[0].id);
        }
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal memuat kategori: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoadingCategories.value = false;
    }
  }

  Future<void> loadChartData(String userId, int categoryId) async {
    try {
      isLoadingChart.value = true;
      final url = Uri.parse("$baseUrl/vital/chart/$userId/$categoryId");
      final res = await http.get(url);
      
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        chartData.value = data.map((json) => ChartDataModel.fromJson(json)).toList();
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal memuat data chart: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoadingChart.value = false;
    }
  }
}
