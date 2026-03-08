import 'package:flutter/material.dart';
import 'package:rehlet_umrah/core/resources/color_manager.dart';
import 'package:rehlet_umrah/core/resources/font_manager.dart';
import 'package:rehlet_umrah/core/resources/style_manager.dart';

/// A widget that displays a "Connection Lost" screen matching the app's design
class NoConnectionScreen extends StatelessWidget {
  const NoConnectionScreen({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tower/Signal icon
              Icon(Icons.cell_tower, size: 120, color: Colors.grey.shade300),
              const SizedBox(height: 24),
              // Connection Lost text
              Text(
                'Connection Lost',
                style: getSemiBoldStyle(
                  color: Colors.grey.shade500,
                  fontSize: FontSize.s20,
                ),
              ),
              const SizedBox(height: 16),
              // Tap to Retry button
              GestureDetector(
                onTap: onRetry,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.refresh, size: 18, color: Colors.grey.shade400),
                    const SizedBox(width: 8),
                    Text(
                      'Tap to Retry',
                      style: getRegularStyle(
                        color: Colors.grey.shade400,
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
