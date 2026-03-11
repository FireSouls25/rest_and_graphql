import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'features/pokemon_list/presentation/bindings/pokemon_list_binding.dart';
import 'features/pokemon_list/presentation/pages/pokemon_list_page.dart';
import 'features/pokemon_detail/presentation/pages/pokemon_detail_page.dart';

void main() {
  runApp(const PokedexApp());
}

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Pokedex Hybrid',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => const PokemonListPage(),
          binding: PokemonListBinding(),
        ),
        GetPage(
          name: '/detail',
          page: () {
            final id = Get.arguments as int;
            return PokemonDetailPage(pokemonId: id);
          },
        ),
      ],
      defaultTransition: Transition.fadeIn,
    );
  }
}
