import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'screens/portfolio_screen.dart';
import 'constants/app_colors.dart';

/// The main entry point for the app.
///
/// This function creates a [MaterialApp] instance and runs it with the given
/// [MyApp] widget as its home.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Set system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarIconBrightness: Brightness.light, // White status bar icons
    ));

    return MaterialApp(
      title: 'Nayla Qanita Alifia Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundGradient.colors.first,
        // textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme)
        //     .apply(bodyColor: AppColors.textPrimary),
      ),
      home: const PortfolioScreen(),
    );
  }
}
