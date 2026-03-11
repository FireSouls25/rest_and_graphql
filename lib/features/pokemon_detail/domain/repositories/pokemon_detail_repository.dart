import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pokemon_detail_entity.dart';

abstract class PokemonDetailRepository {
  Future<Either<Failure, PokemonDetailEntity>> getPokemonDetail(int id);
}
