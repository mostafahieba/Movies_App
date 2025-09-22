import 'package:flutter/material.dart';
import 'package:movies_app/Features/Nowplay/now_playing_screen.dart';
import 'package:movies_app/Features/Onboarding.dart';
import 'package:movies_app/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override

  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      const Duration(seconds: 3),
          () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MovieOnboarding()),
      ),
    );
  }
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Image.asset("assets/popcorn 1.png"),
        ),
      ) ,
    );
  }
}
