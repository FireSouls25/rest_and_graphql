import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../pokemon_detail/domain/repositories/pokemon_detail_repository.dart';
import '../controllers/pokemon_detail_controller.dart';
import '../widgets/stat_bar.dart';
import '../widgets/type_chip.dart';
import '../widgets/ability_chip.dart';
import '../../../../core/constants/type_colors.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/graphql_client.dart';
import '../../../pokemon_detail/data/datasources/graphql_datasource.dart';
import '../../../pokemon_detail/data/datasources/rest_datasource.dart';
import '../../../pokemon_detail/data/repositories/pokemon_detail_repo_impl.dart';
import '../../../pokemon_detail/domain/usecases/get_pokemon_detail.dart';

class PokemonDetailPage extends StatelessWidget {
  final int pokemonId;

  const PokemonDetailPage({super.key, required this.pokemonId});

  @override
  Widget build(BuildContext context) {
    final graphqlClient = GraphQLClientSetup().client;
    final dio = DioClient().dio;

    final remoteDataSource = PokemonDetailRemoteDataSourceImpl(graphqlClient);
    final restDataSource = PokemonDetailRestDataSourceImpl(dio);
    final repository = PokemonDetailRepositoryImpl(
      remoteDataSource,
      restDataSource,
    );
    final getPokemonDetail = GetPokemonDetail(repository);
    final controller = PokemonDetailController(
      getPokemonDetail: getPokemonDetail,
      pokemonId: pokemonId,
    );

    return GetBuilder<PokemonDetailController>(
      init: controller,
      builder: (controller) => _buildContent(controller),
    );
  }

  Widget _buildContent(PokemonDetailController controller) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.error.value!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.fetchPokemonDetail,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final pokemon = controller.pokemon.value;
        if (pokemon == null) return const SizedBox.shrink();

        final primaryType = pokemon.types.isNotEmpty
            ? pokemon.types.first
            : 'normal';
        final backgroundColor = TypeColors.getColor(primaryType);

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              backgroundColor: backgroundColor,
              actions: [
                Obx(
                  () => TextButton.icon(
                    onPressed: controller.toggleApiSource,
                    icon: const Icon(Icons.swap_horiz, color: Colors.white),
                    label: Text(
                      controller.apiSource.value == ApiSource.graphql
                          ? 'GQL'
                          : 'REST',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      bottom: 20,
                      child: CachedNetworkImage(
                        imageUrl: pokemon.imageUrl,
                        width: 200,
                        height: 200,
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(
                              color: Colors.white,
                            ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.error,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              title: Text(
                pokemon.name.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                color: Colors.grey[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: pokemon.types
                            .map(
                              (type) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: TypeChip(type: type),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildInfoCard('Height', '${pokemon.height / 10} m'),
                          _buildInfoCard('Weight', '${pokemon.weight / 10} kg'),
                          _buildInfoCard(
                            '#',
                            pokemon.id.toString().padLeft(3, '0'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'ABILITIES',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: pokemon.abilities
                            .map((ability) => AbilityChip(ability: ability))
                            .toList(),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'STATS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...pokemon.stats.map(
                        (stat) => StatBar(name: stat.name, value: stat.value),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }
}
