import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/knowledgehub_screen.dart';
import 'screens/solarsaving_screen.dart';
import 'screens/govt_schemes_screen.dart';
import 'screens/application_guide_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Disables the debug banner
      title: 'Solar Awareness',
      theme: ThemeData(primarySwatch: Colors.yellow),
      initialRoute: '/', // Starts with the SplashScreen
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => const OtpScreen(),
        '/home': (context) => const HomeScreen(),
        '/knowledgehub': (context) => const KnowledgeHubPage(),
        '/solar': (context) => const SolarSavingScreen(),
        '/schemes': (context) => const GovtSchemesScreen(),
        '/application_guide': (context) => const ApplicationGuideScreen(),
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Coming Soon')),
            body: Center(child: Text('Route ${settings.name} is coming soon!')),
          ),
        );
      },
    );
  }
}
