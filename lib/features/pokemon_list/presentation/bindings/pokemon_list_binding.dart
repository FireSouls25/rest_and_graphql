import 'package:get/get.dart';
import '../../../../core/network/dio_client.dart';
import '../../../pokemon_list/data/datasources/rest_datasource.dart';
import '../../../pokemon_list/data/repositories/pokemon_list_repo_impl.dart';
import '../../../pokemon_list/domain/repositories/pokemon_list_repository.dart';
import '../../../pokemon_list/domain/usecases/get_pokemon_list.dart';
import '../controllers/pokemon_list_controller.dart';

class PokemonListBinding extends Bindings {
  @override
  void dependencies() {
    final dio = DioClient().dio;

    Get.lazyPut<PokemonListRemoteDataSource>(
      () => PokemonListRemoteDataSourceImpl(dio),
    );

    Get.lazyPut<PokemonListRepository>(
      () => PokemonListRepositoryImpl(Get.find()),
    );

    Get.lazyPut<GetPokemonList>(
      () => GetPokemonList(Get.find<PokemonListRepository>()),
    );

    Get.lazyPut<PokemonListController>(() => PokemonListController(Get.find()));
  }
}
