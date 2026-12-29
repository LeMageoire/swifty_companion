import 'package:flutter_test/flutter_test.dart';
import 'package:swifty_companion/fake/fake_user_repository.dart';
import 'package:swifty_companion/models/search_result.dart';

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
}
