import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pokemon_detail_entity.dart';
import '../repositories/pokemon_detail_repository.dart';

class GetPokemonDetail {
  final PokemonDetailRepository repository;

  GetPokemonDetail(this.repository);

  Future<Either<Failure, PokemonDetailEntity>> call(int id) {
    return repository.getPokemonDetail(id);
  }
}
