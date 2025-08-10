// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webseowiz/config/route/routes.dart';
import 'package:webseowiz/config/route/routes_name.dart';
import 'package:webseowiz/model/login_model.dart';
import 'package:webseowiz/repository/repositories.dart';

import '../model/orders_model.dart';

class RiderProvider with ChangeNotifier {
  final _repoClass = RepositoryClass();

  String? _title;
  String? get title => _title;

  // Shared list of orders for UI
  List<Order> _orders = [];
  List<Order> get orders => _orders;

  LoginModel? _loginModel;
  LoginModel? get loginModel => _loginModel;

  bool _load = false;
  bool get load => _load;

  /// Login
  Future<void> login(String email, String password) async {
    _load = true;
    notifyListeners();
    try {
      final response = await _repoClass.login({
        "email": email,
        "password": password,
        "requestFrom": "mobile",
      });

      if (response != null) {
        final model = LoginModel.fromJson(response);
        if (model.success == true) {
          _loginModel = model;
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("loginData", jsonEncode(model.toJson()));
          print("Login successful & saved");
        } else {
          print("Login failed: ${model.message}");
        }
      } else {
        print("Null login response");
      }
    } catch (e) {
      print("Provider login error: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }

  /// Load saved login from SharedPreferences
  Future<void> loadSavedLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString("loginData");
    if (savedData != null) {
      _loginModel = LoginModel.fromJson(jsonDecode(savedData));
      print("Loaded login data from SharedPreferences");
      notifyListeners();
    }
  }

  /// Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("loginData");
    _loginModel = null;
    _orders = [];
    notifyListeners();
    print("User logged out");
  }

  /// Fetch Current Orders
  Future<void> currentOrder() async {
    _load = true;
    _title = 'Current Orders';
    notifyListeners();
    try {
      final response = await _repoClass.currentOrder();
      if (response != null && response['statusCode'] == 200) {
        _orders = [];

        // Add started order if available
        if (response['data']['hasStartedOrder'] == true &&
            response['data']['startedOrder'] != null) {
          _orders.add(Order.fromJson(response['data']['startedOrder']));
        }

        // Add current orders
        if (response['data']['currentOrders'] != null) {
          _orders.addAll(
            List<Order>.from(
              response['data']['currentOrders'].map(
                (order) => Order.fromJson(order),
              ),
            ),
          );
        }
      } else {
        print("Current Orders API failed: $response");
      }
    } catch (e) {
      print("Error fetching current orders: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }

  /// Fetch On-Hold Orders
  Future<void> onHoldOrders() async {
    _load = true;
    _title = 'On Hold Orders';
    notifyListeners();
    try {
      final response = await _repoClass.onHoldOrder();
      if (response != null && response['statusCode'] == 200) {
        final model = OnHoldOrdersResponse.fromJson(response);
        _orders = model.orders ?? [];
      } else {
        print("On Hold Orders API failed: $response");
      }
    } catch (e) {
      print("Error fetching on hold orders: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }

  /// Fetch Cancelled Orders
  Future<void> getCancelledOrder() async {
    _load = true;
    _title = 'Cancelled Orders';
    notifyListeners();
    try {
      final response = await _repoClass.getCancelledOrder();
      if (response != null && response['statusCode'] == 200) {
        final model = CancelledOrdersResponse.fromJson(response);
        _orders = model.orders ?? [];
      } else {
        print("Cancelled Orders API failed: $response");
      }
    } catch (e) {
      print("Error fetching cancelled orders: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }

  /// start order
  Future<void> startOrder(BuildContext context, String orderId) async {
    Map<String, dynamic> data = {
      "status": "Order Started",
      "cancelReason": "",
      "location": "Dummy location",
      "duration": "Dummy duration",
    };

    _load = true;
    notifyListeners();

    try {
      final response = await _repoClass.startOrder(orderId, data);
      if (response['statusCode'] == 200 && response['data'] != null) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          RoutesName.home,
          (route) => false,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Order Started"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print("error: in provider");
      }
    } catch (e) {
      print("error: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }

  /// Delete Order
  Future<void> deleteOrder(
    BuildContext context,
    String orderId,
    String reason,
  ) async {
    Map<String, dynamic> data = {
      "status": "Cancelled",
      "cancelReason": reason,
      "location": "",
      "duration": "",
    };
    _load = true;
    notifyListeners();
    try {
      final response = await _repoClass.deleteOrder(orderId, data);
      if (response['statusCode'] == true && response['data'] != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Order Cancelled",
              style: GoogleFonts.poppins(color: Colors.white),
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print("Delete order failed: $response");
      }
    } catch (e) {
      print("Error deleting order: $e");
    } finally {
      _load = false;
      notifyListeners();
    }
  }
}
