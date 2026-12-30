import 'package:swifty_companion/models/user_profile.dart';

/*
 * Design Notes :
 * using sealed class for SearchResult also to combine state and data in one object, so that the UI can react to state changes and display the appropriate data.
 * https://dart.dev/language/class-modifiers#sealed
 * https://dart.dev/language/class-modifiers-for-apis#sealed-versus-final
 * this results as a value object, so that the UI can react to state changes and display the appropriate data.
 */

sealed class SearchResult;

// we look for one user profile
final class SearchResultFound(final UserProfile profile) extends SearchResult;

/* final is used to make it not extensible */
final class SearchResultNotFound extends SearchResult;

final class SearchResultOffline extends SearchResult;

final class SearchResultUnavailable extends SearchResult;

final class SearchResultTooManyRequests extends SearchResult;

final class SearchResultSessionEnded extends SearchResult;

final class SearchResultUnknownError extends SearchResult;
