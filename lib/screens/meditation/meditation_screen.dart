import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({super.key});

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FeatherIcons.x, color: AppColors.darkText),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Breathe In",
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .fadeIn(duration: 4.seconds)
           .then()
           .fadeOut(duration: 4.seconds), // Simple text fade for demo
           
          const SizedBox(height: 60),
          
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: 200 + (_controller.value * 100),
                  height: 200 + (_controller.value * 100),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.mintGreen.withValues(alpha: 0.6),
                        AppColors.skyBlue.withValues(alpha: 0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        FeatherIcons.wind,
                        size: 50,
                        color: AppColors.mintGreen,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 80),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: AppColors.lavender.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              "05:00",
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.darkText,
              ),
            ),
          ),
          
          const SizedBox(height: 40),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(FeatherIcons.skipBack, size: 32),
                color: AppColors.lightText,
              ),
              const SizedBox(width: 32),
              FloatingActionButton(
                heroTag: 'meditation_fab',
                onPressed: () {
                  if (_controller.isAnimating) {
                    _controller.stop();
                  } else {
                    _controller.repeat(reverse: true);
                  }
                },
                backgroundColor: AppColors.mintGreen,
                child: Icon(
                  _controller.isAnimating ? FeatherIcons.pause : FeatherIcons.play,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(width: 32),
              IconButton(
                onPressed: () {},
                icon: const Icon(FeatherIcons.skipForward, size: 32),
                color: AppColors.lightText,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
