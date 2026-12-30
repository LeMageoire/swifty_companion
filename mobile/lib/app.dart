import 'package:flutter/material.dart';
import 'package:swifty_companion/api/user_repository.dart';
import 'package:swifty_companion/screens/search_view.dart';

class const SwiftyApp({super.key, required final UserRepository users})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Swifty Companion',
    home: SearchView(users: users),
  );
}
