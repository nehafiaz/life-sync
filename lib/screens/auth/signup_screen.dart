// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_feather_icons/flutter_feather_icons.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../theme/app_colors.dart';
// import 'package:provider/provider.dart';
// import '../../models/user_provider.dart';

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});

//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   Future<void> _signUp() async {
//     final userProvider = Provider.of<UserProvider>(context, listen: false);

//     if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill in all fields")),
//       );
//       return;
//     }

//     final success = await userProvider.signUp(
//       email: _emailController.text.trim(),
//       password: _passwordController.text.trim(),
//       name: _nameController.text.trim(),
//     );
    
//     if (!mounted) return;

//     if (success) {
//       context.go('/home');
//     } else if (userProvider.errorMessage != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(userProvider.errorMessage!)),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.softWhite,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Logo
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: AppColors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.mintGreen.withValues(alpha: 0.3),
//                         blurRadius: 20,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     FeatherIcons.heart,
//                     size: 60,
//                     color: AppColors.mintGreen,
//                   ),
//                 ).animate().scale(),

//                 const SizedBox(height: 32),

//                 Text(
//                   "Create Account",
//                   style: GoogleFonts.outfit(
//                     fontSize: 32,
//                     fontWeight: FontWeight.bold,
//                     color: AppColors.darkText,
//                   ),
//                 ).animate().fadeIn().slideY(begin: -0.1, end: 0),

//                 const SizedBox(height: 8),

//                 Text(
//                   "Sign up to get started",
//                   style: GoogleFonts.inter(
//                     color: AppColors.lightText,
//                   ),
//                 ).animate().fadeIn(delay: 100.ms),

//                 const SizedBox(height: 48),

//                 // Name Field
//                 TextField(
//                   controller: _nameController,
//                   decoration: InputDecoration(
//                     labelText: "Name",
//                     prefixIcon: const Icon(FeatherIcons.user),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1, end: 0),

//                 const SizedBox(height: 16),

//                 // Email Field
//                 TextField(
//                   controller: _emailController,
//                   decoration: InputDecoration(
//                     labelText: "Email",
//                     prefixIcon: const Icon(FeatherIcons.mail),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1, end: 0),

//                 const SizedBox(height: 16),

//                 // Password Field
//                 TextField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     labelText: "Password",
//                     prefixIcon: const Icon(FeatherIcons.lock),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1, end: 0),

//                 const SizedBox(height: 32),

//                 // Sign Up Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: Consumer<UserProvider>(
//                     builder: (context, userProvider, child) {
//                       return ElevatedButton(
//                         onPressed: userProvider.isLoading ? null : _signUp,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.mintGreen,
//                           foregroundColor: AppColors.darkText,
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                         child: userProvider.isLoading
//                             ? const SizedBox(
//                                 height: 20,
//                                 width: 20,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   color: AppColors.darkText,
//                                 ),
//                               )
//                             : Text(
//                                 "Sign Up",
//                                 style: GoogleFonts.outfit(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                       );
//                     },
//                   ),
//                 ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1, end: 0),

//                 const SizedBox(height: 16),

//                 // Login Link
//                 TextButton(
//                   onPressed: () => context.go('/login'),
//                   child: Text(
//                     "Already have an account? Sign In",
//                     style: GoogleFonts.inter(color: AppColors.mintGreen),
//                   ),
//                 ).animate().fadeIn(delay: 600.ms),

//                 const SizedBox(height: 16),

//                 // Skip to Home
//                 TextButton(
//                   onPressed: () => context.go('/home'),
//                   child: Text(
//                     "Skip for now",
//                     style: GoogleFonts.inter(color: AppColors.lightText),
//                   ),
//                 ).animate().fadeIn(delay: 700.ms),
//               ],
//             ),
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
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../models/user_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Local state for field errors
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final userProvider = context.read<UserProvider>();

    // Clear previous errors
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
    });

    bool isValid = true;
    if (_nameController.text.trim().isEmpty) {
      setState(() => _nameError = "Name is required");
      isValid = false;
    }
    if (_emailController.text.trim().isEmpty) {
      setState(() => _emailError = "Email is required");
      isValid = false;
    }
    if (_passwordController.text.trim().isEmpty) {
      setState(() => _passwordError = "Password is required");
      isValid = false;
    }

    if (!isValid) return;

    final success = await userProvider.signUp(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      context.go('/home');
    } else {
      // Handle Firebase errors
      final errorCode = userProvider.errorCode;
      setState(() {
        if (errorCode == 'email-already-in-use') {
          _emailError = 'Email already registered';
        } else if (errorCode == 'invalid-email') {
          _emailError = 'Invalid email address';
        } else if (errorCode == 'weak-password') {
          _passwordError = 'Password should be at least 6 characters';
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(userProvider.errorMessage ?? "Signup failed"),
              backgroundColor: Colors.red,
            ),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Dreamy Background Elements
          Positioned(
            top: -80,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: -60,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.skyBlue.withOpacity(0.08),
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        FeatherIcons.userPlus,
                        size: 48,
                        color: AppColors.primary,
                      ),
                    ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

                    const SizedBox(height: 32),

                    Text(
                      "Create Account",
                      style: GoogleFonts.outfit(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                      ),
                    ).animate().fadeIn().slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 8),

                    Text(
                      "Start your wellness journey today",
                      style: GoogleFonts.inter(
                        color: AppColors.lightText,
                        fontSize: 16,
                      ),
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 48),

                    // Card Container
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.05),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _nameController,
                            label: "Full Name",
                            icon: FeatherIcons.user,
                            errorText: _nameError,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _emailController,
                            label: "Email",
                            icon: FeatherIcons.mail,
                            errorText: _emailError,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _passwordController,
                            label: "Password",
                            icon: FeatherIcons.lock,
                            isPassword: true,
                            errorText: _passwordError,
                          ),
                          const SizedBox(height: 32),
                          
                          // Sign Up Button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: Consumer<UserProvider>(
                              builder: (context, userProvider, child) {
                                return ElevatedButton(
                                  onPressed: userProvider.isLoading ? null : _signUp,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 5,
                                    shadowColor: AppColors.primary.withOpacity(0.4),
                                  ),
                                  child: userProvider.isLoading
                                      ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                                        )
                                      : Text(
                                          "Sign Up",
                                          style: GoogleFonts.outfit(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1, end: 0),

                    const SizedBox(height: 24),

                    TextButton(
                      onPressed: () => context.go('/login'),
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: GoogleFonts.inter(color: AppColors.lightText, fontSize: 15),
                          children: [
                            TextSpan(
                              text: "Sign In",
                              style: GoogleFonts.inter(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 600.ms),

                    const SizedBox(height: 8),

                    TextButton(
                      onPressed: () => context.go('/home'),
                      child: Text(
                        "Skip for now",
                        style: GoogleFonts.inter(color: AppColors.lightText.withOpacity(0.7)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 6),
            child: Text(
              errorText,
              style: GoogleFonts.inter(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ).animate().fadeIn().slideX(),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA), // Soft gray/white
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword,
            style: GoogleFonts.inter(color: AppColors.darkText),
            decoration: InputDecoration(
              labelText: label,
              labelStyle: GoogleFonts.inter(color: AppColors.lightText),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              prefixIcon: Icon(icon, color: AppColors.lightText, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}
