import 'package:swifty_companion/api/user_repository.dart' show UserRepository;
import 'package:swifty_companion/models/search_result.dart';
import 'package:swifty_companion/models/user_profile.dart';

class FakeUserRepository implements UserRepository {
  @override
  Future<SearchResult> findByLogin(String login) async => switch (login) {
    'fake-student' => SearchResultFound(
      UserProfile(
        login: 'fake-student',
        email: 'fake-student@example.com',
        imageUrl: 'https://example.com/fake-student.jpg',
        level: 42.0,
        wallet: 1000,
        location: 'Gotham',
        skills: [
          'C',
          'Python',
          'Dart',
        ].map((name) => Skill(name: name, level: 42.0)).toList(),
        projects: [
          Project(name: 'Project 1', mark: 100, status: ProjectStatus.passed),
          Project(name: 'Project 2', mark: 50, status: ProjectStatus.failed),
          Project(name: 'Project 3', mark: null, status: ProjectStatus.ongoing),
        ],
      ),
    ),
    _ => SearchResultNotFound(),
  };
}
