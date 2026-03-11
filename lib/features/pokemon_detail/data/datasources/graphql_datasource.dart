import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../../core/errors/exceptions.dart' as app_exceptions;
import '../models/pokemon_detail_model.dart';

abstract class PokemonDetailRemoteDataSource {
  Future<PokemonDetailModel> getPokemonDetail(int id);
}

class PokemonDetailRemoteDataSourceImpl
    implements PokemonDetailRemoteDataSource {
  final GraphQLClient client;

  PokemonDetailRemoteDataSourceImpl(this.client);

  @override
  Future<PokemonDetailModel> getPokemonDetail(int id) async {
    try {
      const query = '''
        query GetPokemon(\$id: Int!) {
          pokemon_v2_pokemon(where: {id: {_eq: \$id}}) {
            name
            height
            weight
            pokemon_v2_pokemontypes {
              pokemon_v2_type {
                name
              }
            }
            pokemon_v2_pokemonstats {
              base_stat
              pokemon_v2_stat {
                name
              }
            }
            pokemon_v2_pokemonabilities {
              pokemon_v2_ability {
                name
              }
            }
            pokemon_v2_pokemonsprites {
              front_default
            }
          }
        }
      ''';

      final result = await client.query(
        QueryOptions(document: gql(query), variables: {'id': id}),
      );

      if (result.hasException) {
        throw app_exceptions.ServerException(result.exception.toString());
      }

      return PokemonDetailModel.fromGraphQL(result.data!, id);
    } catch (e) {
      if (e is app_exceptions.ServerException) rethrow;
      throw app_exceptions.ServerException(e.toString());
    }
  }
}
