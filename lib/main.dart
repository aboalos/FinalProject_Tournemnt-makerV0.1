import 'package:flutter/material.dart';
import 'package:frontend/pages/TournamentPage%20.dart';
import 'package:frontend/pages/HomePageInApp.dart';
import 'package:frontend/pages/home_page.dart';
import 'package:frontend/pages/login_page.dart';
import 'package:frontend/pages/signup_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Login and Sign Up App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Raleway"),
      initialRoute: '/',
      routes: {
        '/': (context) =>  HomePage(),
        '/login': (context) =>  LoginPage(),
        '/signup': (context) =>  SignupPage(),
        '/homePageInApp': (context) =>  HomePageInApp(),
         '/tournament': (context) =>  TournamentPage(),
      },
    );
  }
}

