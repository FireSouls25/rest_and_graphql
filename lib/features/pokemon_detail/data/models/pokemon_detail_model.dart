import 'dart:convert';

import '../../domain/entities/pokemon_detail_entity.dart';

class PokemonDetailModel extends PokemonDetailEntity {
  PokemonDetailModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.types,
    required super.stats,
    required super.abilities,
    required super.height,
    required super.weight,
  });

  factory PokemonDetailModel.fromGraphQL(Map<String, dynamic> json, int id) {
    final pokemon = json['pokemon_v2_pokemon'] as List;
    if (pokemon.isEmpty) {
      throw Exception('Pokemon not found');
    }

    final data = pokemon[0] as Map<String, dynamic>;
    final types = (data['pokemon_v2_pokemontypes'] as List)
        .map((t) => t['pokemon_v2_type']['name'] as String)
        .toList();

    final stats = (data['pokemon_v2_pokemonstats'] as List)
        .map(
          (s) => PokemonStat(
            name: s['pokemon_v2_stat']['name'] as String,
            value: s['base_stat'] as int,
          ),
        )
        .toList();

    final abilities = (data['pokemon_v2_pokemonabilities'] as List)
        .map((a) => a['pokemon_v2_ability']['name'] as String)
        .toList();

    final spritesData = data['pokemon_v2_pokemonsprites'] as List?;
    String? imageUrl;
    if (spritesData != null && spritesData.isNotEmpty) {
      final spritesJson = spritesData[0]['sprites'];
      if (spritesJson is String && spritesJson.isNotEmpty) {
        final parsed = jsonDecode(spritesJson) as Map<String, dynamic>;
        imageUrl = parsed['front_default'] as String?;
      }
    }
    imageUrl ??=
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

    return PokemonDetailModel(
      id: id,
      name: data['name'] as String,
      imageUrl: imageUrl,
      types: types,
      stats: stats,
      abilities: abilities,
      height: data['height'] as int,
      weight: data['weight'] as int,
    );
  }

  factory PokemonDetailModel.fromRest(Map<String, dynamic> json) {
    final types = (json['types'] as List)
        .map((t) => t['type']['name'] as String)
        .toList();

    final stats = (json['stats'] as List)
        .map(
          (s) => PokemonStat(
            name: s['stat']['name'] as String,
            value: s['base_stat'] as int,
          ),
        )
        .toList();

    final abilities = (json['abilities'] as List)
        .map((a) => a['ability']['name'] as String)
        .toList();

    final sprites = json['sprites'] as Map<String, dynamic>;
    final imageUrl =
        sprites['front_default'] as String? ??
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/${json['id']}.png';

    return PokemonDetailModel(
      id: json['id'] as int,
      name: json['name'] as String,
      imageUrl: imageUrl,
      types: types,
      stats: stats,
      abilities: abilities,
      height: json['height'] as int,
      weight: json['weight'] as int,
    );
  }
}
