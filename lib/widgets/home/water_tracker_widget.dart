// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import 'dart:math' as math;

class WaterTrackerWidget extends StatefulWidget {
  const WaterTrackerWidget({super.key});

  @override
  State<WaterTrackerWidget> createState() => _WaterTrackerWidgetState();
}

class _WaterTrackerWidgetState extends State<WaterTrackerWidget>
    with SingleTickerProviderStateMixin {
  int _currentGlasses = 3;
  final int _goalGlasses = 8;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _incrementWater() {
    if (_currentGlasses < _goalGlasses) {
      setState(() {
        _currentGlasses++;
      });
    }
  }

  void _decrementWater() {
    if (_currentGlasses > 0) {
      setState(() {
        _currentGlasses--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _currentGlasses / _goalGlasses;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.oceanGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [newMethod()],
      ),
      child: Row(
        children: [
          // Water glass animation
          SizedBox(
            width: 80,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glass outline
                Container(
                  width: 60,
                  height: 90,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.white, width: 3),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                ),
                // Water with wave animation
                Positioned(
                  bottom: 0,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(6),
                      bottomRight: Radius.circular(6),
                    ),
                    child: AnimatedBuilder(
                      animation: _waveController,
                      builder: (context, child) {
                        return CustomPaint(
                          size: Size(60, 90 * progress),
                          painter: _WavePainter(
                            waveProgress: _waveController.value,
                            color: AppColors.white.withOpacity(0.8),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ).animate(key: ValueKey(_currentGlasses)).shake(duration: 300.ms),

          const SizedBox(width: 20),

          // Info and controls
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Water Intake",
                  style: GoogleFonts.outfit(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "$_currentGlasses / $_goalGlasses glasses",
                  style: GoogleFonts.inter(
                    color: AppColors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildControlButton(
                      icon: FeatherIcons.minus,
                      onTap: _decrementWater,
                    ),
                    const SizedBox(width: 12),
                    _buildControlButton(
                      icon: FeatherIcons.plus,
                      onTap: _incrementWater,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Progress percentage
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Text(
              '${(progress * 100).toInt()}%',
              style: GoogleFonts.outfit(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  BoxShadow newMethod() {
    return BoxShadow(
      color: AppColors.skyBlue.withOpacity(0.3),
      blurRadius: 15,
      offset: const Offset(0, 8),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.white, size: 20),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final double waveProgress;
  final Color color;

  _WavePainter({required this.waveProgress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    for (double i = 0; i <= size.width; i++) {
      final y =
          math.sin(
            (i / size.width * 2 * math.pi) + (waveProgress * 2 * math.pi),
          ) *
          4;
      path.lineTo(i, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) => true;
}
