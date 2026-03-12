import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/pokemon_detail_entity.dart';
import '../../domain/repositories/pokemon_detail_repository.dart';
import '../datasources/graphql_datasource.dart';
import '../datasources/rest_datasource.dart';

class PokemonDetailRepositoryImpl implements PokemonDetailRepository {
  final PokemonDetailRemoteDataSource remoteDataSource;
  final PokemonDetailRestDataSource restDataSource;

  PokemonDetailRepositoryImpl(this.remoteDataSource, this.restDataSource);

  @override
  Future<Either<Failure, PokemonDetailEntity>> getPokemonDetail(
    int id, {
    ApiSource source = ApiSource.graphql,
  }) async {
    try {
      final result = source == ApiSource.graphql
          ? await remoteDataSource.getPokemonDetail(id)
          : await restDataSource.getPokemonDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    }
  }
}
