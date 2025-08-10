// ignore_for_file: avoid_print
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:webseowiz/data/network/network_services.dart';
import 'package:webseowiz/utils/app_url.dart';
import '../model/login_model.dart';

class RepositoryClass {
  final _services = NetworkApiService();

  Future<dynamic> login(Map<String, dynamic> data) async {
    try {
      return await _services.postApi(AppUrl.login, data);
    } catch (e) {
      print("Login API error: $e");
      return null;
    }
  }

  /// get token from local db
  Future<String?> getTokenFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString("loginData");

    if (jsonString != null) {
      final loginModel = LoginModel.fromJson(jsonDecode(jsonString));
      return loginModel.data?.accessToken;
    }
    return null;
  }

  Future<dynamic> currentOrder() async {
    try {
      final token = await getTokenFromPrefs();
      final response = await _services.getApi(
        AppUrl.currentOrder,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return response;
    } catch (e) {
      print('error: $e');
    }
  }

  Future<dynamic> deleteOrder(
    String orderId,
    Map<String, dynamic> data,
  ) async {
    try {
      final token = await getTokenFromPrefs();
      final response = await _services.patchApi(
        "${AppUrl.updateOrder + orderId}/status",
        data,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return response;
    } catch (e) {
      print('error: $e');
    }
  }

  Future<dynamic> getCancelledOrder() async {
    try {
      final token = await getTokenFromPrefs();
      final response = await _services.getApi(AppUrl.getCancelOrders,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return response;
    } catch (e) {
      print('error: $e');
    }
  }

  Future<dynamic> startOrder(String orderId, Map<String, dynamic> data) async {
    try {
      final token = await getTokenFromPrefs();
      final response = await _services.patchApi("${AppUrl.updateOrder + orderId}/status", data,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return response;
    } catch (e) {
      print('error: $e');
    }
  }

  Future<dynamic> onHoldOrder() async {
    try {
      final token = await getTokenFromPrefs();
      final response = await _services.getApi(AppUrl.onHoldOrder,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      return response;
    } catch (e) {
      print('error: $e');
    }
  }
}
