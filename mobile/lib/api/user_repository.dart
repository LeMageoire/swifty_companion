import 'package:swifty_companion/models/search_result.dart';

abstract interface class UserRepository {
  Future<SearchResult> findByLogin(String login);
}
