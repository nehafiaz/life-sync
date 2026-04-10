// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'theme/app_theme.dart';
// import 'theme/theme_provider.dart';
// import 'models/user_provider.dart';
// import 'router.dart';

// void main() {
//   runApp(const LifeSyncApp());
// }

// class LifeSyncApp extends StatelessWidget {
//   const LifeSyncApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => ThemeProvider()),
//         ChangeNotifierProvider(create: (_) => UserProvider()),
//       ],
//       child: Consumer<ThemeProvider>(
//         builder: (context, themeProvider, child) {
//           return MaterialApp.router(
//             title: 'LifeSync',
//             debugShowCheckedModeBanner: false,
//             theme: AppTheme.lightTheme,
//             darkTheme: AppTheme.darkTheme,
//             themeMode: themeProvider.themeMode,
//             routerConfig: router,
//           );
//         },
//       ),
//     );
//   }
// }







// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'firebase_options.dart'; 
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'models/user_provider.dart';
import 'router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  
  
  await dotenv.load(fileName: ".env");
  print('ENV: Loaded keys: ${dotenv.env.keys}');
  print('ENV: OPENAI_API_KEY exists: ${dotenv.env.containsKey('OPENAI_API_KEY')}');
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const LifeSyncApp());
}

class LifeSyncApp extends StatelessWidget {
  const LifeSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'LifeSync',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            routerConfig: router,
          );
        },
      ),
    );
  }
}
