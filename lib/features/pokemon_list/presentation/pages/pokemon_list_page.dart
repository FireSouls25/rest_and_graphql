import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pokemon_list_controller.dart';
import '../widgets/pokemon_card.dart';
import '../widgets/pokemon_card_shimmer.dart';
import '../../../pokemon_detail/presentation/pages/pokemon_detail_page.dart';

class PokemonListPage extends GetView<PokemonListController> {
  const PokemonListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokedex')),
      body: Obx(() {
        if (controller.error.value != null && controller.pokemonList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.error.value!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.refresh,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refresh,
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (scrollInfo.metrics.pixels >=
                  scrollInfo.metrics.maxScrollExtent - 200) {
                controller.fetchMore();
              }
              return false;
            },
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount:
                  controller.pokemonList.length +
                  (controller.hasMore.value ? 2 : 0),
              itemBuilder: (context, index) {
                if (index >= controller.pokemonList.length) {
                  return const PokemonCardShimmer();
                }

                final pokemon = controller.pokemonList[index];
                return PokemonCard(
                  pokemon: pokemon,
                  onTap: () => Get.to(
                    () => PokemonDetailPage(pokemonId: pokemon.id),
                    transition: Transition.rightToLeft,
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
