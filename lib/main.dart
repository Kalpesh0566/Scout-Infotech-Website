import 'package:flutter/material.dart';
import 'package:profile/home_card/home_page.dart';
import 'package:profile/home_card/portfolio_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'OpenSans',
        ),
      home: HomePage(),
    );
  }
}
