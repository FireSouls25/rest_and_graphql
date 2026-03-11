import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pokemon_list_entity.dart';

abstract class PokemonListRepository {
  Future<Either<Failure, List<PokemonListEntity>>> getPokemonList(
    int offset,
    int limit,
  );
}
