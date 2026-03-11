import 'package:get/get.dart';
import '../../../../core/network/graphql_client.dart';
import '../../../pokemon_detail/data/datasources/graphql_datasource.dart';
import '../../../pokemon_detail/data/repositories/pokemon_detail_repo_impl.dart';
import '../../../pokemon_detail/domain/usecases/get_pokemon_detail.dart';

class PokemonDetailBinding extends Bindings {
  @override
  void dependencies() {
    final client = GraphQLClientSetup().client;

    Get.lazyPut<PokemonDetailRemoteDataSource>(
      () => PokemonDetailRemoteDataSourceImpl(client),
    );

    Get.lazyPut<PokemonDetailRepositoryImpl>(
      () => PokemonDetailRepositoryImpl(Get.find()),
    );

    Get.lazyPut<GetPokemonDetail>(() => GetPokemonDetail(Get.find()));
  }
}
