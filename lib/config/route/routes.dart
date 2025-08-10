import 'package:webseowiz/config/route/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:webseowiz/view/home_screen.dart';
import 'package:webseowiz/view/login_screen.dart';
import 'package:webseowiz/view/order_details_screen.dart';
import 'package:webseowiz/view/splash_screen.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.login:
        return MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        );

      case RoutesName.splash:
        return MaterialPageRoute(
          builder: (context) => const SplashScreen(),
        );

      case RoutesName.home:
        return MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        );

      case RoutesName.orderDetails:
      // Expecting a Map<String, dynamic> as arguments
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => OrderDetailsScreen(
            orderNumber: args['orderNumber'],
            clientName: args['clientName'],
            clientPhone: args['clientPhone'],
            clientAddress: args['clientAddress'],
            paymentMethod: args['paymentMethod'],
            totalAmount: args['totalAmount'],
            status: args['status'],
            products: args['products'], // List<Map<String, dynamic>>
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('No route defined'),
            ),
          ),
        );
    }
  }
}
