import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/graphql_client.dart';
import '../../../pokemon_detail/data/datasources/graphql_datasource.dart';
import '../../../pokemon_detail/data/datasources/rest_datasource.dart';
import '../../../pokemon_detail/data/repositories/pokemon_detail_repo_impl.dart';
import '../../../pokemon_detail/domain/usecases/get_pokemon_detail.dart';

class PokemonDetailBinding extends Bindings {
  @override
  void dependencies() {
    final graphqlClient = GraphQLClientSetup().client;
    final dio = DioClient().dio;

    Get.lazyPut<PokemonDetailRemoteDataSource>(
      () => PokemonDetailRemoteDataSourceImpl(graphqlClient),
    );

    Get.lazyPut<PokemonDetailRestDataSource>(
      () => PokemonDetailRestDataSourceImpl(dio),
    );

    Get.lazyPut<PokemonDetailRepositoryImpl>(
      () => PokemonDetailRepositoryImpl(
        Get.find<PokemonDetailRemoteDataSource>(),
        Get.find<PokemonDetailRestDataSource>(),
      ),
    );

    Get.lazyPut<GetPokemonDetail>(() => GetPokemonDetail(Get.find()));
  }
}
