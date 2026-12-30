/*
 * Design Notes :
 * https://stackoverflow.com/questions/50431055/what-is-the-difference-between-the-const-and-final-keywords-in-dart
 * https://news.dartlang.org/2012/06/const-static-final-oh-my.html
 * https://dart.dev/resources/dart-cheatsheet
 * 
 * 
 * Note: Positional Arguments would also work here for simplicity, but named arguments can be used for better readability and maintainability.
 * I would recommend using named arguments for classes with multiple fields, especially when the fields are of the same type, to avoid confusion and improve code clarity.
 * class const Skill(final String name,final double level); example with positional arguments
 * using modern Dart syntax.
 */

// instanciation is Skill(name: 'Dart', level: 7.42);
class const Skill({required final String name, required final double level});

//enum for Project Status
enum ProjectStatus { passed, failed, ongoing, unknown }

//!TODO: optional fields to be later inspected by reading payload
class const Project({
  required final String name,
  final int? mark,
  required final ProjectStatus status,
});

// required optional is meaningful, so it's caller's responsibility to provide the optional fields if they are needed, otherwise they will be null.
//!TODO: location could be an enum as it represents a finite set of values ("Gotham", "Asgard", "Unknown")
// they used a three state logic for null, empty and value
class const UserProfile({
  required final String login,
  required final String? email,
  required final String? imageUrl,
  required final double? level,
  required final int? wallet,
  required final String? location,
  required final List<Skill>?
  skills, // you could have no skills, so this is optional
  required final List<Project>?
  projects, // you could have no projects finished, so this is optional
});
