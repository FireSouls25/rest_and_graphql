import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/pokemon_detail_entity.dart';
import '../../domain/repositories/pokemon_detail_repository.dart';
import '../datasources/graphql_datasource.dart';

class PokemonDetailRepositoryImpl implements PokemonDetailRepository {
  final PokemonDetailRemoteDataSource remoteDataSource;

  PokemonDetailRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, PokemonDetailEntity>> getPokemonDetail(int id) async {
    try {
      final result = await remoteDataSource.getPokemonDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    }
  }
}
