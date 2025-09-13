
import 'package:fitness_time/core/routing/routers_app.dart';
import 'package:fitness_time/featuers/home/ui/home_screen.dart';
import 'package:fitness_time/featuers/login/login_with_username_pass_scren.dart';
import 'package:fitness_time/featuers/splash/ui/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRouting {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash screen
      case Routes.splashScreen:
        return MaterialPageRoute(
          builder: (_) => SplashScreen(),
        );
      // Login screen
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => LoginWithUsernamePassScren(),
        );
      //  Home screen

      case Routes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );
      // Details Meals
      // case Routes.detailsMeilsScreen:
      //   final mealsModel = settings.arguments as MealsModel;
      //   return MaterialPageRoute(
      //     builder: (_) => DetailsMeilsScreen(
      //       mealsModel: mealsModel,
      //     ),
      //   );
      // Edit Meals
      // case Routes.editMeals:
      //   final mealsModel = settings.arguments as MealsModel;
      //   return MaterialPageRoute(
      //     builder: (_) => EditMealsScreen(
      //       mealsModel: mealsModel,
      //     ),
      //   );
      default:
        return null;
    }
  }
}
