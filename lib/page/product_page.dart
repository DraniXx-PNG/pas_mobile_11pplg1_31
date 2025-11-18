import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/controllers/favorite_controller.dart';
import 'package:pas_mobile_11pplg1_31/controllers/product_controller.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

    final ProductController controller = Get.put(ProductController());
    final FavoriteController controllerFav = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text('Premier League Table'),
    ),
    body: Container(
      margin: EdgeInsets.all(10.0),
      child: Obx((){
       if(controller.isLoading.value){
        return Center(child: CircularProgressIndicator(),);
       }
        return RefreshIndicator(
          onRefresh: () {
           return controller.fetchProduct(); },
          child: ListView.builder(
            itemCount: controller.standings.value.length,
            itemBuilder: (context, index) {
            final product = controller.standings[index];
            return Card(child: ListTile(
              leading: CircleAvatar(backgroundImage: NetworkImage(product.image),),
              title: Text(product.title.toString()),
              subtitle: Text("\$${product.price.toString()}"),
               trailing: IconButton(
                  icon: const Icon(Icons.bookmark_add_outlined, color: Colors.red),
                  onPressed: () {
                    controllerFav.addToFavorite(product);
                    Get.snackbar(
                      "Added",
                      "${product.title} added to favorites",
                      snackPosition: SnackPosition.BOTTOM,
                    );
          })
               ),
              );
            },),
        );
      }),
    ),

    );
  }
}