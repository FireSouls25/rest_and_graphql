import 'package:graphql_flutter/graphql_flutter.dart';
import '../constants/api_urls.dart';

class GraphQLClientSetup {
  static final GraphQLClientSetup _instance = GraphQLClientSetup._internal();
  factory GraphQLClientSetup() => _instance;
  late final GraphQLClient client;

  GraphQLClientSetup._internal() {
    final httpLink = HttpLink(ApiUrls.graphqlBaseUrl);
    client = GraphQLClient(link: httpLink, cache: GraphQLCache());
  }
}
