import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webseowiz/config/route/routes_name.dart';
import 'package:webseowiz/provider/provider.dart';
import 'config/route/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RiderProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RoutesName.splash,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
