import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/helpers/db_helper.dart';
import 'package:pas_mobile_11pplg1_31/models/product_model.dart';

class FavoriteController extends GetxController {


  var favoriteProducts = <ProductModel>[].obs;
  final dbHelper = DbHelper(); 

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final favorites = await dbHelper.getFavorites();
    favoriteProducts.assignAll(favorites);
  }
Future<void> addToFavorite(ProductModel product) async {
    if (!favoriteProducts.any((p) => p.id == product.id)) {
      favoriteProducts.add(product);
      await dbHelper.insertFavorite(product); 
    }
  }
Future<void> removeFavorite(int id) async {
  favoriteProducts.removeWhere((p) => p.id == id);
  await dbHelper.removeFavorite(id);
}

}