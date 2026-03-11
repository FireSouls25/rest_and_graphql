import 'package:get/get.dart';
import '../../domain/entities/pokemon_list_entity.dart';
import '../../domain/usecases/get_pokemon_list.dart';

class PokemonListController extends GetxController {
  final GetPokemonList getPokemonList;

  PokemonListController(this.getPokemonList);

  final pokemonList = <PokemonListEntity>[].obs;
  final isLoading = false.obs;
  final hasMore = true.obs;
  final error = Rxn<String>();
  int _offset = 0;
  static const int _limit = 20;

  @override
  void onInit() {
    super.onInit();
    fetchMore();
  }

  Future<void> fetchMore() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;
    error.value = null;

    final result = await getPokemonList(_offset, _limit);

    result.fold(
      (failure) {
        error.value = failure.message;
      },
      (pokemon) {
        pokemonList.addAll(pokemon);
        _offset += _limit;
        if (pokemon.length < _limit) {
          hasMore.value = false;
        }
      },
    );

    isLoading.value = false;
  }

  Future<void> refresh() async {
    _offset = 0;
    hasMore.value = true;
    pokemonList.clear();
    await fetchMore();
  }
}
