class PokemonDetailEntity {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final List<PokemonStat> stats;
  final List<String> abilities;
  final int height;
  final int weight;

  PokemonDetailEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.stats,
    required this.abilities,
    required this.height,
    required this.weight,
  });
}

class PokemonStat {
  final String name;
  final int value;

  PokemonStat({required this.name, required this.value});
}
