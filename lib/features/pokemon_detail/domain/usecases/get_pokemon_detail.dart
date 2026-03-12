import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/pokemon_detail_entity.dart';
import '../repositories/pokemon_detail_repository.dart';

class GetPokemonDetail {
  final PokemonDetailRepository repository;

  GetPokemonDetail(this.repository);

  Future<Either<Failure, PokemonDetailEntity>> call(
    int id, {
    ApiSource source = ApiSource.graphql,
  }) {
    return repository.getPokemonDetail(id, source: source);
  }
}
