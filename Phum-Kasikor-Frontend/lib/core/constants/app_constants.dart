import 'package:flutter/foundation.dart';

class ApiConstants {
  // Override with --dart-define=API_BASE_URL=http://<host>:8000/api.
  // 10.0.2.2 is the Android Emulator's host-machine alias; a physical
  // device should use the computer's LAN IPv4 address.
  static const String _configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );

  static String get baseUrl {
    final configured = _configuredBaseUrl.trim();
    final value = configured.isNotEmpty
        ? configured
        : defaultTargetPlatform == TargetPlatform.android
            ? 'http://10.0.2.2:8000/api'
            : 'http://127.0.0.1:8000/api';
    return value.replaceFirst(RegExp(r'/+$'), '');
  }

  // API endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify';
  static const String firebaseVerify = '/auth/firebase/verify';

  static const String profile = '/profile';
  static const String chooseRole = '/profile/choose-role';
  static const String setupProfile = '/profile/setup';
  static const String setupLocation = '/profile/location';

  // Customer
  static const String customerProducts = '/customer/products';
  static const String customerProductCategories = '/customer/categories';
  static const String customerCart = '/customer/cart';
  static const String customerOrders = '/customer/orders';

  // Farmer
  static const String farmerFarms = '/farmer/farms';
  static const String farmerOrders = '/farmer/orders';
}
