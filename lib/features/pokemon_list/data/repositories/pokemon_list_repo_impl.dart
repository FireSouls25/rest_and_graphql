import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/pokemon_list_entity.dart';
import '../../domain/repositories/pokemon_list_repository.dart';
import '../datasources/rest_datasource.dart';

class PokemonListRepositoryImpl implements PokemonListRepository {
  final PokemonListRemoteDataSource remoteDataSource;

  PokemonListRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<PokemonListEntity>>> getPokemonList(
    int offset,
    int limit,
  ) async {
    try {
      final result = await remoteDataSource.getPokemonList(offset, limit);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    }
  }
}
