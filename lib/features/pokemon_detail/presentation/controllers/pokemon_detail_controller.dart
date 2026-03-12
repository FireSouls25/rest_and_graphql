import 'package:get/get.dart';
import '../../domain/entities/pokemon_detail_entity.dart';
import '../../domain/repositories/pokemon_detail_repository.dart';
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
  final apiSource = ApiSource.graphql.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPokemonDetail();
  }

  void toggleApiSource() {
    apiSource.value = apiSource.value == ApiSource.graphql
        ? ApiSource.rest
        : ApiSource.graphql;
    fetchPokemonDetail();
  }

  Future<void> fetchPokemonDetail() async {
    isLoading.value = true;
    error.value = null;

    final result = await getPokemonDetail(pokemonId, source: apiSource.value);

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
