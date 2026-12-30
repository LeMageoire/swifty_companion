import 'package:flutter/material.dart';
import 'package:swifty_companion/api/user_repository.dart';

class const SearchView({super.key, required final UserRepository users})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Users')),
    body: const Center(child: Text('Search a city')),
  );
}
