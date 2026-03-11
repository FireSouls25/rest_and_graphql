import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pokemon_list_entity.dart';
import '../repositories/pokemon_list_repository.dart';

class GetPokemonList {
  final PokemonListRepository repository;

  GetPokemonList(this.repository);

  Future<Either<Failure, List<PokemonListEntity>>> call(int offset, int limit) {
    return repository.getPokemonList(offset, limit);
  }
}
