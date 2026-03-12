import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/pokemon_detail_model.dart';

abstract class PokemonDetailRestDataSource {
  Future<PokemonDetailModel> getPokemonDetail(int id);
}

class PokemonDetailRestDataSourceImpl implements PokemonDetailRestDataSource {
  final Dio dio;

  PokemonDetailRestDataSourceImpl(this.dio);

  @override
  Future<PokemonDetailModel> getPokemonDetail(int id) async {
    try {
      final response = await dio.get('/pokemon/$id');
      return PokemonDetailModel.fromRest(response.data);
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Server error');
    }
  }
}
