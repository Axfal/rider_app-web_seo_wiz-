import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webseowiz/config/route/routes.dart';
import 'package:webseowiz/config/route/routes_name.dart';
import 'package:webseowiz/provider/provider.dart';
import 'package:webseowiz/view/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      timer();
    });
  }

  void checkUserLogin(BuildContext context) async {
    final provider = Provider.of<RiderProvider>(context, listen: false);

    // Load saved login data from SharedPreferences (optional, if not loaded elsewhere)
    await provider.loadSavedLogin();

    if (provider.loginModel?.data != null) {
      // User is logged in, go to home
      await getCurrentOrders();
      Navigator.pushReplacementNamed(context, RoutesName.home);
    } else {
      // User not logged in, go to login screen
      Navigator.pushReplacementNamed(context, RoutesName.login);
    }
  }

  Future<void> getCurrentOrders() async {
    final provider = Provider.of<RiderProvider>(context, listen: false);
    await provider.currentOrder();
  }

  void timer() {
    Timer(const Duration(seconds: 3), () => checkUserLogin(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF5722), // Deep Orange
              Color(0xFFF4511E), // Slightly darker orange
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Use an icon or your app logo here
              Icon(Icons.delivery_dining, size: 100, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                "Rider App",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Delivering with speed and care",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white70,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 40),
              // Loading indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
