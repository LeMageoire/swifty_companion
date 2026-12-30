import 'package:flutter/material.dart';
import 'package:swifty_companion/app.dart';
import 'package:swifty_companion/fake/fake_user_repository.dart';

void main() => runApp(SwiftyApp(users: FakeUserRepository()));
