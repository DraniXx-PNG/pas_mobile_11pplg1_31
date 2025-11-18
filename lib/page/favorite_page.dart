import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_31/controllers/favorite_controller.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController controllerFav = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
      ),

      body: Obx(() {
        if (controllerFav.favoriteProducts.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada item favorit",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controllerFav.favoriteProducts.length,
          itemBuilder: (context, index) {
            final item = controllerFav.favoriteProducts[index];

            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.only(bottom: 12),

              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [

                    // FOTO PRODUK
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.image,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // NAMA PRODUK + HARGA
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "\$${item.price}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                    ),

                    // TOMBOL DELETE FAVORITE
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        controllerFav.removeFavorite(item.id);
                        Get.snackbar(
                          "Removed",
                          "${item.title} removed",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    )
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
