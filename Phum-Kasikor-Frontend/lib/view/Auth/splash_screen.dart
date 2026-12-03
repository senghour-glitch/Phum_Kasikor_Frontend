import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phum_kasikors/color/color.dart';
import 'package:phum_kasikors/core/network/api_client.dart';
import 'package:phum_kasikors/core/stroage/token_stroage.dart';
import 'package:phum_kasikors/model/farmer/user_model.dart';
import 'package:phum_kasikors/core/routes/app_routes.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final token = await TokenStorage.getToken();
    if (token == null || token.isEmpty) {
      if (mounted) Get.offAllNamed(AppRoutes.onboarding);
      return;
    }

    try {
      final response = await ApiClient.get('me');
      if (response is Map && response['user'] is Map) {
        final user = UserModel.fromJson(
          Map<String, dynamic>.from(response['user'] as Map),
        );
        await TokenStorage.saveRole(user.role.name);
        if (mounted) {
          Get.offAllNamed(
            user.role == UserRole.farmer
                ? AppRoutes.farmerHome
                : AppRoutes.costumerHomescreen,
          );
        }
        return;
      }
    } catch (_) {
      // A 401 clears the invalid token in ApiClient. Network errors leave the
      // saved token in place so the user can retry after connectivity returns.
    }
    if (mounted) Get.offAllNamed(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2E7D32),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 10),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/logo.jpg',
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 100,
                            height: 100,
                            color: AppColors.surface,
                            child: const Icon(
                              Icons.eco,
                              color: AppColors.primary,
                              size: 50,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'PHUM KASIKOR',
                      style: TextStyle(
                        color: AppColors.textOnPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Farm Fresh, Direct to You',
                      style: TextStyle(
                        color: AppColors.textOnPrimary.withValues(alpha: 0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
 // Bottom App Version Label
              Text(
                'Version 1.0.0',
                style: TextStyle(
                  color: AppColors.textOnPrimary.withValues(alpha: 0.6),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'ភូមិកសិករ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'PHUM KASIKOR',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
              const SizedBox(height: 18),
              TextButton(
                onPressed: () => Get.offNamed('/onboarding'),
                child: const Text(
                  'Tap to continue',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
