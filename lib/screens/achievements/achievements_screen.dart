// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_feather_icons/flutter_feather_icons.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:confetti/confetti.dart';
// import '../../theme/app_colors.dart';

// class AchievementsScreen extends StatefulWidget {
//   const AchievementsScreen({super.key});

//   @override
//   State<AchievementsScreen> createState() => _AchievementsScreenState();
// }

// class _AchievementsScreenState extends State<AchievementsScreen> {
//   late ConfettiController _confettiController;

//   final List<Map<String, dynamic>> _achievements = [
//     {
//       'title': 'First Steps',
//       'description': 'Complete your first habit',
//       'icon': FeatherIcons.award,
//       'color': AppColors.bronze,
//       'unlocked': true,
//       'date': 'Nov 20, 2025',
//     },
//     {
//       'title': 'Week Warrior',
//       'description': 'Maintain a 7-day streak',
//       'icon': FeatherIcons.zap,
//       'color': AppColors.silver,
//       'unlocked': true,
//       'date': 'Nov 25, 2025',
//     },
//     {
//       'title': 'Meditation Master',
//       'description': 'Meditate for 30 days',
//       'icon': FeatherIcons.wind,
//       'color': AppColors.gold,
//       'unlocked': true,
//       'date': 'Nov 27, 2025',
//     },
//     {
//       'title': 'Hydration Hero',
//       'description': 'Drink 8 glasses daily for a week',
//       'icon': FeatherIcons.droplet,
//       'color': AppColors.skyBlue,
//       'unlocked': true,
//       'date': 'Nov 26, 2025',
//     },
//     {
//       'title': 'Perfect Month',
//       'description': 'Complete all habits for 30 days',
//       'icon': FeatherIcons.star,
//       'color': AppColors.gold,
//       'unlocked': false,
//       'progress': 0.6,
//     },
//     {
//       'title': 'Wellness Champion',
//       'description': 'Reach 100% wellness score',
//       'icon': FeatherIcons.award,
//       'color': AppColors.gold,
//       'unlocked': false,
//       'progress': 0.85,
//     },
//     {
//       'title': 'Social Butterfly',
//       'description': 'Share 5 achievements',
//       'icon': FeatherIcons.share2,
//       'color': AppColors.coral,
//       'unlocked': false,
//       'progress': 0.4,
//     },
//     {
//       'title': 'Early Bird',
//       'description': 'Complete morning routine 20 times',
//       'icon': FeatherIcons.sunrise,
//       'color': AppColors.peach,
//       'unlocked': false,
//       'progress': 0.3,
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _confettiController = ConfettiController(
//       duration: const Duration(seconds: 3),
//     );
//   }

//   @override
//   void dispose() {
//     _confettiController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final unlockedCount = _achievements
//         .where((a) => a['unlocked'] == true)
//         .length;

//     return Scaffold(
//       backgroundColor: AppColors.softWhite,
//       body: Stack(
//         children: [
//           CustomScrollView(
//             slivers: [
//               // App Bar
//               SliverAppBar(
//                 expandedHeight: 200,
//                 floating: false,
//                 pinned: true,
//                 backgroundColor: AppColors.mintGreen,
//                 flexibleSpace: FlexibleSpaceBar(
//                   title: Text(
//                     "Achievements",
//                     style: GoogleFonts.outfit(
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.white,
//                     ),
//                   ),
//                   background: Container(
//                     decoration: const BoxDecoration(
//                       gradient: AppColors.achievementGradient,
//                     ),
//                     child: Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const SizedBox(height: 40),
//                           const Icon(
//                             FeatherIcons.award,
//                             color: AppColors.white,
//                             size: 60,
//                           ).animate().scale(
//                             duration: 600.ms,
//                             curve: Curves.elasticOut,
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             "$unlockedCount / ${_achievements.length}",
//                             style: GoogleFonts.outfit(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.white,
//                             ),
//                           ).animate().fadeIn(delay: 300.ms),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),

//               // Achievements Grid
//               SliverPadding(
//                 padding: const EdgeInsets.all(24),
//                 sliver: SliverGrid(
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                     childAspectRatio: 0.85,
//                   ),
//                   delegate: SliverChildBuilderDelegate((context, index) {
//                     final achievement = _achievements[index];
//                     return _buildAchievementCard(achievement, index);
//                   }, childCount: _achievements.length),
//                 ),
//               ),
//             ],
//           ),

//           // Confetti
//           Align(
//             alignment: Alignment.topCenter,
//             child: ConfettiWidget(
//               confettiController: _confettiController,
//               blastDirectionality: BlastDirectionality.explosive,
//               particleDrag: 0.05,
//               emissionFrequency: 0.05,
//               numberOfParticles: 50,
//               gravity: 0.1,
//               colors: const [
//                 AppColors.gold,
//                 AppColors.mintGreen,
//                 AppColors.skyBlue,
//                 AppColors.coral,
//                 AppColors.lavender,
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAchievementCard(Map<String, dynamic> achievement, int index) {
//     final isUnlocked = achievement['unlocked'] == true;

//     return GestureDetector(
//       onTap: () {
//         if (isUnlocked) {
//           _confettiController.play();
//           _showAchievementDetail(achievement);
//         }
//       },
//       child:
//           Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: AppColors.white,
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(
//                     color: isUnlocked
//                         ? achievement['color'].withOpacity(0.5)
//                         : AppColors.lightText.withOpacity(0.2),
//                     width: 2,
//                   ),
//                   boxShadow: isUnlocked
//                       ? [
//                           BoxShadow(
//                             color: achievement['color'].withOpacity(0.3),
//                             blurRadius: 15,
//                             offset: const Offset(0, 8),
//                           ),
//                         ]
//                       : null,
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Icon
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         gradient: isUnlocked
//                             ? LinearGradient(
//                                 colors: [
//                                   achievement['color'],
//                                   achievement['color'].withOpacity(0.7),
//                                 ],
//                               )
//                             : null,
//                         color: isUnlocked
//                             ? null
//                             : AppColors.lightText.withOpacity(0.2),
//                         shape: BoxShape.circle,
//                         boxShadow: isUnlocked
//                             ? [
//                                 BoxShadow(
//                                   color: achievement['color'].withOpacity(0.4),
//                                   blurRadius: 12,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ]
//                             : null,
//                       ),
//                       child: Icon(
//                         achievement['icon'],
//                         color: isUnlocked
//                             ? AppColors.white
//                             : AppColors.lightText,
//                         size: 32,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     // Title
//                     Text(
//                       achievement['title'],
//                       textAlign: TextAlign.center,
//                       style: GoogleFonts.outfit(
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                         color: isUnlocked
//                             ? AppColors.darkText
//                             : AppColors.lightText,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     // Description
//                     Text(
//                       achievement['description'],
//                       textAlign: TextAlign.center,
//                       style: GoogleFonts.inter(
//                         fontSize: 11,
//                         color: AppColors.lightText,
//                         height: 1.3,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),

//                     const SizedBox(height: 12),

//                     // Status
//                     if (isUnlocked)
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: AppColors.success.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               FeatherIcons.check,
//                               color: AppColors.success,
//                               size: 12,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               "Unlocked",
//                               style: GoogleFonts.inter(
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.w600,
//                                 color: AppColors.success,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     else
//                       Column(
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: LinearProgressIndicator(
//                               value: achievement['progress'],
//                               backgroundColor: AppColors.lightText.withOpacity(
//                                 0.2,
//                               ),
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 achievement['color'],
//                               ),
//                               minHeight: 4,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             "${(achievement['progress'] * 100).toInt()}%",
//                             style: GoogleFonts.inter(
//                               fontSize: 10,
//                               color: AppColors.lightText,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                   ],
//                 ),
//               )
//               .animate()
//               .fadeIn(delay: (index * 100).ms)
//               .scale(begin: const Offset(0.8, 0.8)),
//     );
//   }

//   void _showAchievementDetail(Map<String, dynamic> achievement) {
//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
//         child: Container(
//           padding: const EdgeInsets.all(32),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [achievement['color'].withOpacity(0.2), AppColors.white],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//             borderRadius: BorderRadius.circular(28),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       achievement['color'],
//                       achievement['color'].withOpacity(0.7),
//                     ],
//                   ),
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: achievement['color'].withOpacity(0.4),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                     ),
//                   ],
//                 ),
//                 child: Icon(
//                   achievement['icon'],
//                   color: AppColors.white,
//                   size: 48,
//                 ),
//               ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

//               const SizedBox(height: 24),

//               Text(
//                 achievement['title'],
//                 textAlign: TextAlign.center,
//                 style: GoogleFonts.outfit(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.darkText,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               Text(
//                 achievement['description'],
//                 textAlign: TextAlign.center,
//                 style: GoogleFonts.inter(
//                   fontSize: 14,
//                   color: AppColors.lightText,
//                   height: 1.5,
//                 ),
//               ),

//               const SizedBox(height: 8),

//               Text(
//                 "Unlocked on ${achievement['date']}",
//                 style: GoogleFonts.inter(
//                   fontSize: 12,
//                   color: AppColors.lightText,
//                   fontStyle: FontStyle.italic,
//                 ),
//               ),

//               const SizedBox(height: 24),

//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       onPressed: () => Navigator.pop(context),
//                       icon: const Icon(FeatherIcons.share2, size: 18),
//                       label: const Text("Share"),
//                       style: OutlinedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () => Navigator.pop(context),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: achievement['color'],
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: const Text("Close"),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';
import '../../theme/app_colors.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  late ConfettiController _confetti;

  /// Current filter state
  /// 0 = All, 1 = Earned, 2 = In Progress
  int _filterIndex = 0;

  final List<Map<String, dynamic>> _achievements = [
    {
      'title': 'First Steps',
      'description': 'Complete your first habit',
      'icon': FeatherIcons.award,
      'color': AppColors.bronze,
      'unlocked': true,
      'date': 'Nov 20, 2025',
      'level': 1,
    },
    {
      'title': 'Week Warrior',
      'description': 'Maintain a 7-day streak',
      'icon': FeatherIcons.zap,
      'color': AppColors.silver,
      'unlocked': true,
      'date': 'Nov 25, 2025',
      'level': 2,
    },
    {
      'title': 'Meditation Master',
      'description': 'Meditate for 30 days',
      'icon': FeatherIcons.wind,
      'color': AppColors.gold,
      'unlocked': true,
      'date': 'Nov 27, 2025',
      'level': 3,
    },
    {
      'title': 'Hydration Hero',
      'description': 'Drink 8 glasses daily for a week',
      'icon': FeatherIcons.droplet,
      'color': AppColors.skyBlue,
      'unlocked': true,
      'date': 'Nov 26, 2025',
      'level': 1,
    },
    {
      'title': 'Perfect Month',
      'description': 'Complete all habits for 30 days',
      'icon': FeatherIcons.star,
      'color': AppColors.gold,
      'unlocked': false,
      'progress': 0.6,
      'nextGoal': '12 days remaining',
    },
    {
      'title': 'Wellness Champion',
      'description': 'Reach 100% wellness score',
      'icon': FeatherIcons.award,
      'color': AppColors.gold,
      'unlocked': false,
      'progress': 0.85,
      'nextGoal': 'Score 92+ to unlock',
    },
    {
      'title': 'Social Butterfly',
      'description': 'Share 5 achievements',
      'icon': FeatherIcons.share2,
      'color': AppColors.coral,
      'unlocked': false,
      'progress': 0.4,
      'nextGoal': '3 more shares needed',
    },
    {
      'title': 'Early Bird',
      'description': 'Complete morning routine 20 times',
      'icon': FeatherIcons.sunrise,
      'color': AppColors.peach,
      'unlocked': false,
      'progress': 0.3,
      'nextGoal': '14 more mornings',
    },
  ];

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredAchievements {
    switch (_filterIndex) {
      case 1:
        return _achievements.where((a) => a['unlocked'] == true).toList();
      case 2:
        return _achievements.where((a) => a['unlocked'] == false).toList();
      default:
        return _achievements;
    }
  }

  @override
  Widget build(BuildContext context) {
    final unlockedCount = _achievements.where((a) => a['unlocked']).length;

    return Scaffold(
      backgroundColor: AppColors.softWhite,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildHeader(unlockedCount),
              _buildFilterChips(),
              _buildGrid(),
            ],
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.06,
              numberOfParticles: 55,
              gravity: 0.12,
              colors: const [
                AppColors.gold,
                AppColors.mintGreen,
                AppColors.skyBlue,
                AppColors.coral,
                AppColors.lavender,
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  SliverAppBar _buildHeader(int unlockedCount) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.mintGreen,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          "Achievements",
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.achievementGradient,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                FeatherIcons.award,
                color: AppColors.white,
                size: 62,
              ).animate().scale(duration: 700.ms, curve: Curves.elasticOut),

              const SizedBox(height: 10),

              Text(
                "$unlockedCount / ${_achievements.length} unlocked",
                style: GoogleFonts.outfit(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ).animate().fadeIn(delay: 350.ms),
            ],
          ),
        ),
      ),
    );
  }

  // FILTER TABS
  SliverToBoxAdapter _buildFilterChips() {
    final filters = ["All", "Earned", "In-Progress"];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 6),
        child: Row(
          children: List.generate(filters.length, (i) {
            final selected = _filterIndex == i;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: selected,
                label: Text(
                  filters[i],
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    color: selected ? AppColors.darkText : AppColors.lightText,
                  ),
                ),
                backgroundColor: AppColors.white,
                selectedColor: AppColors.mintGreen,
                onSelected: (_) => setState(() => _filterIndex = i),
              ),
            );
          }),
        ),
      ),
    );
  }

  // GRID
  SliverPadding _buildGrid() {
    return SliverPadding(
      padding: const EdgeInsets.all(24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final achievement = _filteredAchievements[index];
          return _buildAchievementCard(achievement, index);
        }, childCount: _filteredAchievements.length),
      ),
    );
  }

  // CARD
  Widget _buildAchievementCard(Map<String, dynamic> a, int index) {
    final isUnlocked = a['unlocked'] == true;

    return GestureDetector(
      onTap: () {
        if (isUnlocked) {
          _confetti.play();
        }
        _showAchievementDetail(a);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isUnlocked
                ? a['color'].withOpacity(.6)
                : AppColors.lightText.withOpacity(.25),
            width: 2,
          ),
          boxShadow: [
            if (isUnlocked)
              BoxShadow(
                color: a['color'].withOpacity(.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ICON BADGE
            AnimatedContainer(
                  duration: 300.ms,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isUnlocked
                        ? LinearGradient(
                            colors: [a['color'], a['color'].withOpacity(.7)],
                          )
                        : null,
                    color: !isUnlocked
                        ? AppColors.lightText.withOpacity(.25)
                        : null,
                  ),
                  child: Icon(
                    a['icon'],
                    color: isUnlocked ? AppColors.white : AppColors.lightText,
                    size: 30,
                  ),
                )
                .animate(target: isUnlocked ? 1 : 0)
                .scale(
                  begin: const Offset(.9, .9),
                  end: const Offset(1.15, 1.15),
                ),

            const SizedBox(height: 12),

            Text(
              a['title'],
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: isUnlocked ? AppColors.darkText : AppColors.lightText,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              a['description'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 11,
                height: 1.3,
                color: AppColors.lightText,
              ),
            ),

            const SizedBox(height: 10),

            if (isUnlocked) _earnedBadge(a) else _progressSection(a),
          ],
        ),
      ).animate().fadeIn(delay: (index * 90).ms),
    );
  }

  Widget _earnedBadge(Map<String, dynamic> a) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(FeatherIcons.check, color: AppColors.success, size: 12),
          const SizedBox(width: 4),
          Text(
            "Unlocked • Level ${a['level']}",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 10,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  Widget _progressSection(Map<String, dynamic> a) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: a['progress'],
            minHeight: 5,
            backgroundColor: AppColors.lightText.withOpacity(.2),
            valueColor: AlwaysStoppedAnimation(a['color']),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "${(a['progress'] * 100).toInt()}% • ${a['nextGoal']}",
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.lightText,
          ),
        ),
      ],
    );
  }

  // DETAIL DIALOG
  void _showAchievementDetail(Map<String, dynamic> a) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [a['color'].withOpacity(.18), AppColors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                a['icon'],
                size: 58,
                color: a['color'],
              ).animate().scale(curve: Curves.elasticOut),

              const SizedBox(height: 18),

              Text(
                a['title'],
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                a['description'],
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: AppColors.lightText,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 10),

              if (a['unlocked'] == true)
                Text(
                  "Unlocked on ${a['date']}",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: AppColors.lightText,
                  ),
                )
              else
                Text(
                  a['nextGoal'],
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.lightText,
                  ),
                ),

              const SizedBox(height: 22),

              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: a['color'],
                  minimumSize: const Size(double.infinity, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text("Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
