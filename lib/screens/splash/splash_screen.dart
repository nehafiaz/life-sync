// ignore_for_file: deprecated_member_use, unused_import

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _progressController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Main animation controller for breathing effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    // Progress controller for the 60-second timer
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.0, 0.4, curve: Curves.easeIn)),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.0, 0.4, curve: Curves.easeOutBack)),
    );

    _controller.repeat(reverse: true);
    _progressController.forward();

    _navigate();
  }

  void _navigate() async {
    // Wait for 30 seconds (synced with animation)
    await Future.delayed(const Duration(seconds: 30));
    if (!mounted) return;
    context.go('/onboarding');
  }

  @override
  void dispose() {
    _controller.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Dreamy Background Elements - Animated Bubbles
          ...List.generate(5, (index) {
            final size = (index + 1) * 100.0;
            return Positioned(
              top: index.isEven ? -50 : null,
              bottom: index.isOdd ? -50 : null,
              left: index.isEven ? -50 : null,
              right: index.isOdd ? -50 : null,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.mintGreen.withOpacity(0.05),
                      AppColors.primary.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    duration: Duration(seconds: 3 + index),
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2),
                    curve: Curves.easeInOut,
                  )
                  .move(
                    duration: Duration(seconds: 5 + index),
                    begin: const Offset(0, 0),
                    end: Offset(index.isEven ? 20 : -20, index.isOdd ? 20 : -20),
                  ),
            );
          }),

          // Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.15),
                            blurRadius: 60,
                            offset: const Offset(0, 20),
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(
                        FeatherIcons.activity,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 56),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      Text(
                        "LifeSync",
                        style: GoogleFonts.outfit(
                          fontSize: 52,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkText,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Elevate your daily routine",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: AppColors.lightText,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
                
                // Detailed Loading Indicator
                SizedBox(
                  width: 200,
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _progressController,
                        builder: (context, child) {
                          return LinearProgressIndicator(
                            value: _progressController.value,
                            backgroundColor: AppColors.softWhite,
                            color: AppColors.mintGreen,
                            minHeight: 4,
                            borderRadius: BorderRadius.circular(4),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Loading your experience...",
                        style: GoogleFonts.inter(
                          color: AppColors.lightText.withOpacity(0.6),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 1.seconds),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
