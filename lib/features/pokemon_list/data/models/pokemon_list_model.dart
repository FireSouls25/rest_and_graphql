import '../../domain/entities/pokemon_list_entity.dart';

class PokemonListModel extends PokemonListEntity {
  PokemonListModel({
    required super.name,
    required super.url,
    required super.id,
    required super.imageUrl,
  });

  factory PokemonListModel.fromJson(Map<String, dynamic> json, int index) {
    final url = json['url'] as String;
    final id = int.parse(url.split('/').where((s) => s.isNotEmpty).last);
    final imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

    return PokemonListModel(
      name: json['name'] as String,
      url: url,
      id: id,
      imageUrl: imageUrl,
    );
  }
}
