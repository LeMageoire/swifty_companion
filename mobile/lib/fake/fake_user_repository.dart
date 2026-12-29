import 'package:swifty_companion/api/user_repository.dart' show UserRepository;
import 'package:swifty_companion/models/search_result.dart';
import 'package:swifty_companion/models/user_profile.dart';

/// Answers without network, with invented students. Each login is a scenario.
class FakeUserRepository implements UserRepository {
  @override
  Future<SearchResult> findByLogin(String login) async => switch (login) {
    'fake-student' => SearchResultFound(_student),
    'fake-partial' => SearchResultFound(_partial),
    'fake-empty' => SearchResultFound(_empty),
    'fake-large' => SearchResultFound(_large),
    'fake-offline' => SearchResultOffline(),
    _ => SearchResultNotFound(),
  };
}

/// Everything is there, with one project for each status.
const _student = UserProfile(
  login: 'fake-student',
  email: 'fake-student@example.com',
  imageUrl: 'https://example.com/fake-student.jpg',
  level: 9.42,
  wallet: 1000,
  location: 'Gotham',
  skills: [
    Skill(name: 'C', level: 11.05), // 5 %, not 50 %
    Skill(name: 'Python', level: 7.42),
    Skill(name: 'Dart', level: 3.9),
  ],
  projects: [
    Project(name: 'Project 1', mark: 100, status: ProjectStatus.passed),
    Project(name: 'Project 2', mark: 50, status: ProjectStatus.failed),
    Project(name: 'Project 3', mark: null, status: ProjectStatus.ongoing),
    Project(name: 'Project 4', mark: null, status: ProjectStatus.unknown),
  ],
);

/// `null` means that 42 did not send the data.
const _partial = UserProfile(
  login: 'fake-partial',
  email: null,
  imageUrl: null,
  level: null,
  wallet: 5,
  location: 'Asgard',
  skills: [Skill(name: 'C', level: 2.5)],
  projects: null,
);

/// An empty list means that there is nothing yet.
const _empty = UserProfile(
  login: 'fake-empty',
  email: 'fake-empty@example.com',
  imageUrl: 'https://example.com/fake-empty.jpg',
  level: 0,
  wallet: 0,
  location: null,
  skills: [],
  projects: [],
);

const _longName =
    'A very long name that never fits on one line, even on a large phone';

/// Long lists and long names, to test the layout and the scroll.
/// `final` and not `const`: the lists are built when the app runs.
final _large = UserProfile(
  login: 'fake-large',
  email: 'fake-large@example.com',
  imageUrl: 'https://example.com/fake-large.jpg',
  level: 21,
  wallet: 999999,
  location: _longName,
  skills: [
    for (var i = 1; i <= 30; i++)
      Skill(name: '$_longName, skill $i', level: i + 0.25),
  ],
  projects: [
    for (var i = 1; i <= 300; i++)
      Project(
        name: '$_longName, project $i',
        mark: i.isEven ? 100 : null,
        status: i.isEven ? ProjectStatus.passed : ProjectStatus.ongoing,
      ),
  ],
);
