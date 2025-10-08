import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pad/features/auth/presentation/pages/login_page.dart';
import 'package:pad/features/auth/presentation/pages/register_page.dart';
import 'package:pad/features/chat/presentation/pages/chat_pages.dart';
import 'package:pad/features/favorites/pages/favorite_pages.dart';
import 'package:pad/features/home/data/models/property.dart';
import 'package:pad/features/home/presentation/pages/home_page.dart';
import 'package:pad/features/home/presentation/pages/property_detail_page.dart';
import 'package:pad/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:pad/features/search/presentation/pages/search_page.dart';
import 'package:pad/features/settings/presentation/pages/settings_page.dart';
import 'package:pad/features/splash/presentation/splash_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingPage());

      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());

      case '/property-detail':
        final property = settings.arguments as Property;
        return MaterialPageRoute(
          builder: (_) => PropertyDetailPage(property: property),
        );

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('Route ${settings.name}'))),
        );
    }
  }
}

class AppRoutes {
  static const String initial = '/';
  static const String home = '/home';
  static const String search = '/search';
  static const String favorites = '/favorites';
  static const String messages = '/messages';
  static const String profile = '/profile';
  static const String propertyDetail = '/property-detail';
  static const String login = '/login';
  static const String register = '/register';
  static const String onboarding = '/onboarding';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomePage(),
    home: (context) => const HomePage(),
    search: (context) => const SearchPage(),
    favorites: (context) => const FavoritesPage(),
    messages: (context) => const MessagesPage(),
    profile: (context) => const ProfilePage(),
    login: (context) => const LoginPage(),
    register: (context) => const RegisterPage(),
    onboarding: (context) => const OnboardingPage(),
  };

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case propertyDetail:
        final property = settings.arguments as Property;
        return MaterialPageRoute(
          builder: (context) => PropertyDetailPage(property: property),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (context) =>
              const Scaffold(body: Center(child: Text('Page non trouvée'))),
        );
    }
  }
}

// Navigation Helper Class
class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Future<dynamic> navigateTo(String routeName, {dynamic arguments}) {
    return navigatorKey.currentState!.pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  static Future<dynamic> navigateAndReplace(
    String routeName, {
    dynamic arguments,
  }) {
    return navigatorKey.currentState!.pushReplacementNamed(
      routeName,
      arguments: arguments,
    );
  }

  static Future<dynamic> navigateAndClearStack(
    String routeName, {
    dynamic arguments,
  }) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  static void goBack() {
    return navigatorKey.currentState!.pop();
  }

  static bool canGoBack() {
    return navigatorKey.currentState!.canPop();
  }
}
