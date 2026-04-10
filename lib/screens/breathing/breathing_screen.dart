// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import 'dart:math' as math;

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with TickerProviderStateMixin {
  late AnimationController _breathController;
  late AnimationController _particleController;
  late Animation<double> _breathAnimation;

  bool _isBreathing = false;
  int _breathCount = 0;
  String _breathPhase = 'Tap to Start';

  final Map<String, Map<String, int>> _breathingPatterns = {
    '4-7-8 Technique': {'inhale': 4, 'hold': 7, 'exhale': 8},
    'Box Breathing': {'inhale': 4, 'hold': 4, 'exhale': 4},
    'Deep Breathing': {'inhale': 6, 'hold': 2, 'exhale': 6},
    'Calm Breathing': {'inhale': 3, 'hold': 3, 'exhale': 5},
  };

  String _selectedPattern = '4-7-8 Technique';

  @override
  void initState() {
    super.initState();

    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _breathAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );

    _breathController.addStatusListener(_onBreathStatusChanged);
  }

  void _onBreathStatusChanged(AnimationStatus status) {
    if (!_isBreathing) return;

    final pattern = _breathingPatterns[_selectedPattern]!;

    if (status == AnimationStatus.completed) {
      setState(() => _breathPhase = 'Hold...');
      Future.delayed(Duration(seconds: pattern['hold']!), () {
        if (!_isBreathing) return;
        setState(() => _breathPhase = 'Exhale...');
        _breathController.reverse();
      });
    } else if (status == AnimationStatus.dismissed) {
      setState(() {
        _breathCount++;
        _breathPhase = 'Inhale...';
      });
      Future.delayed(const Duration(milliseconds: 500), () {
        if (_isBreathing) _breathController.forward();
      });
    }
  }

  void _toggleBreathing() {
    setState(() {
      _isBreathing = !_isBreathing;
      if (_isBreathing) {
        _breathCount = 0;
        _breathPhase = 'Inhale...';
        _breathController.forward();
      } else {
        _breathPhase = 'Tap to Start';
        _breathController.stop();
        _breathController.reset();
      }
    });
  }

  @override
  void dispose() {
    _breathController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.lavender,
              AppColors.skyBlue,
              AppColors.mintGreen,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        FeatherIcons.arrowLeft,
                        color: AppColors.white,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Breathing Exercise",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              const Spacer(),

              // Breathing circle with particles
              Stack(
                alignment: Alignment.center,
                children: [
                  // Animated particles
                  ...List.generate(12, (index) {
                    return AnimatedBuilder(
                      animation: _particleController,
                      builder: (context, child) {
                        final angle = (index * 30.0) * math.pi / 180;
                        final distance =
                            150 +
                            (math.sin(_particleController.value * 2 * math.pi) *
                                20);
                        final x =
                            math.cos(
                              angle + _particleController.value * 2 * math.pi,
                            ) *
                            distance;
                        final y =
                            math.sin(
                              angle + _particleController.value * 2 * math.pi,
                            ) *
                            distance;

                        return Transform.translate(
                          offset: Offset(x, y),
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white.withOpacity(0.6),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.white.withOpacity(0.4),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }),

                  // Main breathing circle
                  GestureDetector(
                    onTap: _toggleBreathing,
                    child: AnimatedBuilder(
                      animation: _breathAnimation,
                      builder: (context, child) {
                        return Container(
                          width: 250 * _breathAnimation.value,
                          height: 250 * _breathAnimation.value,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white.withOpacity(0.2),
                            border: Border.all(
                              color: AppColors.white,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.white.withOpacity(0.5),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _isBreathing
                                      ? FeatherIcons.wind
                                      : FeatherIcons.play,
                                  color: AppColors.white,
                                  size: 48,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _breathPhase,
                                  style: GoogleFonts.outfit(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Breath count
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      FeatherIcons.activity,
                      color: AppColors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '$_breathCount breaths',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ).animate(key: ValueKey(_breathCount)).scale(duration: 300.ms),

              const SizedBox(height: 32),

              // Pattern selector
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Breathing Pattern",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _breathingPatterns.keys.map((pattern) {
                        final isSelected = _selectedPattern == pattern;
                        return GestureDetector(
                          onTap: () {
                            if (!_isBreathing) {
                              setState(() => _selectedPattern = pattern);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              pattern,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppColors.mintGreen
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
