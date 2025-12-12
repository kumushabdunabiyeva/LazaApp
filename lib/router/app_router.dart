import 'package:flutter/material.dart';
import 'package:just_cloth_exam/screens/choose_screen.dart';
import 'package:just_cloth_exam/screens/detail_screen.dart';
import 'package:just_cloth_exam/screens/login1_screen.dart';

import 'package:just_cloth_exam/screens/onboarding_screen.dart';
import 'package:just_cloth_exam/screens/splash_screen.dart';
import 'package:just_cloth_exam/screens/third_screen.dart';
import 'package:just_cloth_exam/screens/welcome_screen.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (context) =>SplashScreen());
      case '/home':
        return MaterialPageRoute(builder: (context) => ChooseScreen());
      case '/search':
        return MaterialPageRoute(builder: (context) =>WelcomeScreen() );
         case '/search':
        return MaterialPageRoute(builder: (context) =>LoginScreen() );  
      default:
        return MaterialPageRoute(
          builder:
              (context) =>
                  Scaffold(body: Center(child: Text('Bunday screen yoq'))),
        );
    }
  }
}