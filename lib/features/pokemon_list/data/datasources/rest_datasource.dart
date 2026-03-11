import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/pokemon_list_model.dart';

abstract class PokemonListRemoteDataSource {
  Future<List<PokemonListModel>> getPokemonList(int offset, int limit);
}

class PokemonListRemoteDataSourceImpl implements PokemonListRemoteDataSource {
  final Dio dio;

  PokemonListRemoteDataSourceImpl(this.dio);

  @override
  Future<List<PokemonListModel>> getPokemonList(int offset, int limit) async {
    try {
      final response = await dio.get(
        '/pokemon',
        queryParameters: {'offset': offset, 'limit': limit},
      );

      final results = response.data['results'] as List;
      final List<PokemonListModel> pokemonList = [];

      for (int i = 0; i < results.length; i++) {
        pokemonList.add(PokemonListModel.fromJson(results[i], offset + i));
      }

      return pokemonList;
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Server error');
    }
  }
}
