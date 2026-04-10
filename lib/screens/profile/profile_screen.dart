// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_feather_icons/flutter_feather_icons.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:go_router/go_router.dart';
// import '../../theme/app_colors.dart';
// import '../../theme/theme_provider.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final isDark = themeProvider.isDarkMode;

//     // Demo user data
//     const userName = 'Neha';
//     const userEmail = 'neha@lifesync.com';

//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(24),
//         child: SafeArea(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),
//               // Profile Header
//               Center(
//                 child: Column(
//                   children: [
//                     Stack(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(4),
//                           decoration: const BoxDecoration(
//                             shape: BoxShape.circle,
//                             gradient: AppColors.primaryGradient,
//                           ),
//                           child: const CircleAvatar(
//                             radius: 50,
//                             backgroundColor: AppColors.white,
//                             child: Icon(
//                               FeatherIcons.user,
//                               size: 40,
//                               color: AppColors.mintGreen,
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 0,
//                           right: 0,
//                           child: Container(
//                             padding: const EdgeInsets.all(8),
//                             decoration: BoxDecoration(
//                               color: AppColors.mintGreen,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 color: AppColors.white,
//                                 width: 2,
//                               ),
//                             ),
//                             child: const Icon(
//                               FeatherIcons.camera,
//                               size: 16,
//                               color: AppColors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ).animate().scale(),
//                     const SizedBox(height: 16),
//                     Text(
//                       userName,
//                       style: GoogleFonts.outfit(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Theme.of(context).textTheme.bodyLarge?.color,
//                       ),
//                     ).animate().fadeIn(delay: 200.ms),
//                     const SizedBox(height: 4),
//                     Text(
//                       userEmail,
//                       style: GoogleFonts.inter(color: AppColors.lightText),
//                     ).animate().fadeIn(delay: 300.ms),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 32),

//               // Stats Cards
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildStatCard(
//                       context,
//                       "Habits",
//                       "12",
//                       FeatherIcons.checkCircle,
//                       AppColors.mintGreen,
//                       0,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: _buildStatCard(
//                       context,
//                       "Streak",
//                       "7 days",
//                       FeatherIcons.zap,
//                       AppColors.peach,
//                       100,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 32),

//               // Quick Access Section
//               Text(
//                 "Quick Access",
//                 style: GoogleFonts.outfit(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).textTheme.bodyLarge?.color,
//                 ),
//               ).animate().fadeIn(delay: 200.ms),

//               const SizedBox(height: 16),

//               GridView.count(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 12,
//                 mainAxisSpacing: 12,
//                 childAspectRatio: 2.2,
//                 children: [
//                   _buildQuickAccessCard(
//                     context,
//                     "Analytics",
//                     FeatherIcons.barChart2,
//                     AppColors.skyBlue,
//                     () => context.push('/analytics'),
//                   ),
//                   _buildQuickAccessCard(
//                     context,
//                     "Goals",
//                     FeatherIcons.target,
//                     AppColors.mintGreen,
//                     () => context.push('/goals'),
//                   ),
//                   _buildQuickAccessCard(
//                     context,
//                     "Breathing",
//                     FeatherIcons.wind,
//                     AppColors.lavender,
//                     () => context.push('/breathing'),
//                   ),
//                   _buildQuickAccessCard(
//                     context,
//                     "Achievements",
//                     FeatherIcons.award,
//                     AppColors.gold,
//                     () => context.push('/achievements'),
//                   ),
//                 ],
//               ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.1, end: 0),

//               const SizedBox(height: 32),

//               // Settings Section
//               Text(
//                 "Settings",
//                 style: GoogleFonts.outfit(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Theme.of(context).textTheme.bodyLarge?.color,
//                 ),
//               ).animate().fadeIn(delay: 350.ms),

//               const SizedBox(height: 16),

//               _buildSettingsTile(
//                 context,
//                 "Dark Mode",
//                 FeatherIcons.moon,
//                 AppColors.lavender,
//                 trailing: Switch(
//                   value: isDark,
//                   onChanged: (value) => themeProvider.toggleTheme(value),
//                   activeThumbColor: AppColors.mintGreen,
//                   // ignore: deprecated_member_use
//                   activeTrackColor: AppColors.mintGreen.withOpacity(0.5),
//                 ),
//                 delay: 400,
//               ),

//               _buildSettingsTile(
//                 context,
//                 "Notifications",
//                 FeatherIcons.bell,
//                 AppColors.skyBlue,
//                 trailing: const Icon(
//                   FeatherIcons.chevronRight,
//                   color: AppColors.lightText,
//                 ),
//                 onTap: () => _showNotificationsDialog(context),
//                 delay: 500,
//               ),

//               _buildSettingsTile(
//                 context,
//                 "Privacy",
//                 FeatherIcons.lock,
//                 AppColors.mintGreen,
//                 trailing: const Icon(
//                   FeatherIcons.chevronRight,
//                   color: AppColors.lightText,
//                 ),
//                 onTap: () => _showPrivacyDialog(context),
//                 delay: 600,
//               ),

//               _buildSettingsTile(
//                 context,
//                 "Help & Support",
//                 FeatherIcons.helpCircle,
//                 AppColors.coral,
//                 trailing: const Icon(
//                   FeatherIcons.chevronRight,
//                   color: AppColors.lightText,
//                 ),
//                 onTap: () => _showHelpDialog(context),
//                 delay: 700,
//               ),

//               _buildSettingsTile(
//                 context,
//                 "About",
//                 FeatherIcons.info,
//                 AppColors.peach,
//                 trailing: const Icon(
//                   FeatherIcons.chevronRight,
//                   color: AppColors.lightText,
//                 ),
//                 onTap: () => _showAboutDialog(context),
//                 delay: 800,
//               ),

//               const SizedBox(height: 24),

//               // Logout Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('Logout (Demo)')),
//                     );
//                   },
//                   icon: const Icon(FeatherIcons.logOut),
//                   label: const Text("Logout"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.peach,
//                     foregroundColor: AppColors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ),
//               ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.1, end: 0),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(
//     BuildContext context,
//     String label,
//     String value,
//     IconData icon,
//     Color color,
//     int delay,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             // ignore: deprecated_member_use
//             color: color.withOpacity(0.2),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: color, size: 32),
//           const SizedBox(height: 12),
//           Text(
//             value,
//             style: GoogleFonts.outfit(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: AppColors.darkText,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: GoogleFonts.inter(color: AppColors.lightText, fontSize: 12),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(delay: delay.ms).scale();
//   }

//   Widget _buildQuickAccessCard(
//     BuildContext context,
//     String title,
//     IconData icon,
//     Color color,
//     VoidCallback onTap,
//   ) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.circular(16),
//           // ignore: deprecated_member_use
//           border: Border.all(color: color.withOpacity(0.3), width: 1.5),
//           boxShadow: [
//             BoxShadow(
//               // ignore: deprecated_member_use
//               color: color.withOpacity(0.15),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 // ignore: deprecated_member_use
//                 color: color.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: color, size: 20),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 title,
//                 style: GoogleFonts.outfit(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 14,
//                   color: AppColors.darkText,
//                 ),
//               ),
//             ),
//             const Icon(
//               FeatherIcons.chevronRight,
//               color: AppColors.lightText,
//               size: 16,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSettingsTile(
//     BuildContext context,
//     String title,
//     IconData icon,
//     Color iconColor, {
//     Widget? trailing,
//     VoidCallback? onTap,
//     required int delay,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         leading: Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             // ignore: deprecated_member_use
//             color: iconColor.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: iconColor, size: 20),
//         ),
//         title: Text(
//           title,
//           style: GoogleFonts.outfit(
//             fontWeight: FontWeight.w500,
//             color: Theme.of(context).textTheme.bodyLarge?.color,
//           ),
//         ),
//         trailing: trailing,
//       ),
//     ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1, end: 0);
//   }

//   void _showNotificationsDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 // ignore: deprecated_member_use
//                 color: AppColors.skyBlue.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(FeatherIcons.bell, color: AppColors.skyBlue),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               "Notifications",
//               style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         content: Text(
//           "Notification settings will help you stay on track with your wellness goals. Configure reminders for habits, meditation, and daily check-ins.",
//           style: GoogleFonts.inter(),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showPrivacyDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 // ignore: deprecated_member_use
//                 color: AppColors.mintGreen.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(FeatherIcons.lock, color: AppColors.mintGreen),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               "Privacy",
//               style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         content: Text(
//           "Your privacy is important to us. All your data is stored securely and never shared with third parties. You have full control over your information.",
//           style: GoogleFonts.inter(),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showHelpDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 // ignore: deprecated_member_use
//                 color: AppColors.coral.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(
//                 FeatherIcons.helpCircle,
//                 color: AppColors.coral,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               "Help & Support",
//               style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Need help? We're here for you!",
//               style: GoogleFonts.inter(fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               "📧 Email: support@lifesync.com\n📱 Phone: +1 (555) 123-4567\n💬 Chat: Available 24/7",
//               style: GoogleFonts.inter(),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAboutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 // ignore: deprecated_member_use
//                 color: AppColors.peach.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Icon(FeatherIcons.info, color: AppColors.peach),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               "About LifeSync",
//               style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Version 1.0.0",
//               style: GoogleFonts.inter(fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               "LifeSync is your personal wellness companion, helping you build better habits, track your progress, and achieve balance in life.",
//               style: GoogleFonts.inter(),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               "© 2025 LifeSync. All rights reserved.",
//               style: GoogleFonts.inter(
//                 fontSize: 12,
//                 color: AppColors.lightText,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }
// }







// ignore_for_file: deprecated_member_use, unused_element, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/theme_provider.dart';
import '../../models/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final userProvider = context.watch<UserProvider>();
    final isDark = themeProvider.isDarkMode;

    /// 🔄 STILL LOADING
    if (userProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    /// ❌ USER LOGGED IN BUT PROFILE NOT FOUND
    if (userProvider.userProfile == null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  FeatherIcons.alertCircle,
                  size: 48,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  "Profile not found",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Your account exists, but profile data is missing.\nPlease contact support or login again.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: AppColors.lightText),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    await context.read<UserProvider>().signOut();
                    if (context.mounted) context.go('/login');
                  },
                  child: const Text("Back to Login"),
                ),
              ],
            ),
          ),
        ),
      );
    }

    /// ✅ REAL USER PROFILE
    final user = userProvider.userProfile!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// PROFILE HEADER
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundColor: AppColors.white,
                            child: Icon(
                              FeatherIcons.user,
                              size: 40,
                              color: AppColors.mintGreen,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.mintGreen,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.white,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              FeatherIcons.camera,
                              size: 16,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ).animate().scale(),

                    const SizedBox(height: 16),

                    Text(
                      user.name,
                      style: GoogleFonts.outfit(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 4),

                    Text(
                      user.email,
                      style: GoogleFonts.inter(color: AppColors.lightText),
                    ).animate().fadeIn(delay: 300.ms),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              /// STATS
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      "Habits",
                      "12",
                      FeatherIcons.checkCircle,
                      AppColors.mintGreen,
                      0,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      "Streak",
                      "7 days",
                      FeatherIcons.zap,
                      AppColors.peach,
                      100,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              /// QUICK ACCESS
              Text(
                "Quick Access",
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildQuickAccessCard(
                    context,
                    "Analytics",
                    FeatherIcons.barChart2,
                    const Color(0xFF00BFA5), // Vibrant Mint
                    () => context.push('/analytics'),
                  ),
                  _buildQuickAccessCard(
                    context,
                    "Goals",
                    FeatherIcons.target,
                    const Color(0xFFFF6F61), // Coral
                    () => context.push('/goals'),
                  ),
                  _buildQuickAccessCard(
                    context,
                    "Breathing",
                    FeatherIcons.wind,
                    const Color(0xFF6C63FF), // Indigo
                    () => context.push('/breathing'),
                  ),
                  _buildQuickAccessCard(
                    context,
                    "Achievements",
                    FeatherIcons.award,
                    const Color(0xFFFFD700), // Gold
                    () => context.push('/achievements'),
                  ),
                ],
              ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.1, end: 0),

              const SizedBox(height: 32),

              const SizedBox(height: 32),

              /// SETTINGS

              const SizedBox(height: 24),

              /// LOGOUT
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await context.read<UserProvider>().signOut();
                    if (context.mounted) context.go('/login');
                  },
                  icon: const Icon(FeatherIcons.logOut),
                  label: const Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.peach,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- helper widgets (UNCHANGED) ----------

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
    int delay,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(color: AppColors.lightText, fontSize: 12),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).scale();
  }

  Widget _buildQuickAccessCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: AppColors.darkText,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    String title,
    IconData icon,
    Color iconColor, {
    Widget? trailing,
    VoidCallback? onTap,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: iconColor),
        title: Text(title),
        trailing: trailing,
      ),
    ).animate().fadeIn(delay: delay.ms);
  }
}
