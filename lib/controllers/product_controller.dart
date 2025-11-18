import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg1_31/models/product_model.dart';

class ProductController extends GetxController {
  var isLoading = false.obs;
  var standings = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProduct();
  }

  Future<void> fetchProduct() async {
    const url = "https://fakestoreapi.com/products";

    try {
      isLoading.value = true;

      final response = await http.get(Uri.parse(url));

      print("status code ${response.statusCode}");
      print("json result ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body); 
        final List standingData = data;

        standings.assignAll(
          standingData.map((e) => ProductModel.fromJson(e)).toList(),
        );
      } else {
        Get.snackbar("Error", "Status code: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
