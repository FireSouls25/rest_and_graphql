import 'package:get/get.dart';
import '../../domain/entities/pokemon_detail_entity.dart';
import '../../domain/usecases/get_pokemon_detail.dart';

class PokemonDetailController extends GetxController {
  final GetPokemonDetail getPokemonDetail;
  final int pokemonId;

  PokemonDetailController({
    required this.getPokemonDetail,
    required this.pokemonId,
  });

  final pokemon = Rxn<PokemonDetailEntity>();
  final isLoading = false.obs;
  final error = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    fetchPokemonDetail();
  }

  Future<void> fetchPokemonDetail() async {
    isLoading.value = true;
    error.value = null;

    final result = await getPokemonDetail(pokemonId);

    result.fold(
      (failure) {
        error.value = failure.message;
      },
      (pokemonData) {
        pokemon.value = pokemonData;
      },
    );

    isLoading.value = false;
  }
}
