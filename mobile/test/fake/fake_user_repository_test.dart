import 'package:flutter_test/flutter_test.dart';
import 'package:swifty_companion/fake/fake_user_repository.dart';
import 'package:swifty_companion/models/search_result.dart';
import 'package:swifty_companion/models/user_profile.dart';

/// Searches [login], and fails the test when no profile is found.
Future<UserProfile> findProfile(String login) async {
  final result = await FakeUserRepository().findByLogin(login);
  return (result as SearchResultFound).profile;
}

void main() {
  test('finds a known user', () async {
    final users = FakeUserRepository();

    final results = await users.findByLogin('fake-student');

    expect(
      results,
      isA<SearchResultFound>().having(
        (found) => found.profile.login,
        'login',
        'fake-student',
      ),
    );
  });

  test('does not find an unknown login', () async {
    final users = FakeUserRepository();

    final results = await users.findByLogin('unknown-user');

    expect(results, isA<SearchResultNotFound>());
  });

  test('fake-offline has no network', () async {
    final users = FakeUserRepository();

    final results = await users.findByLogin('fake-offline');

    expect(results, isA<SearchResultOffline>());
  });

  test('fake-student has a project for each status', () async {
    final profile = await findProfile('fake-student');

    final statuses = profile.projects?.map((project) => project.status);

    expect(statuses, unorderedEquals(ProjectStatus.values));
  });

  test('fake-partial misses some data', () async {
    final profile = await findProfile('fake-partial');

    expect(profile.email, isNull);
    expect(profile.imageUrl, isNull);
    expect(profile.level, isNull);
    expect(profile.projects, isNull);
    expect(profile.skills, isNotEmpty);
  });

  test('fake-empty has empty lists, not missing ones', () async {
    final profile = await findProfile('fake-empty');

    expect(profile.skills, isEmpty);
    expect(profile.projects, isEmpty);
  });

  test('fake-large has long lists and long names', () async {
    final profile = await findProfile('fake-large');

    expect(profile.skills, hasLength(30));
    expect(profile.projects, hasLength(300));
    expect(profile.skills?.first.name.length, greaterThan(60));
    expect(profile.projects?.first.name.length, greaterThan(60));
    expect(
      profile.projects?.where((project) => project.mark == null),
      isNotEmpty,
    );
  });
}
