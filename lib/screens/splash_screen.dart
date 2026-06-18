import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
@override
void initState() {
super.initState();

// initState() runs ONCE when the screen is first created.
// Perfect place to start our 3-second timer.
Future.delayed(const Duration(seconds: 3), () {
// 'mounted' check: make sure the screen still exists
  // before navigating (good practice — avoids crashes).
  if (mounted) {
    // pushReplacementNamed REPLACES the splash screen with login.
    // The splash is destroyed — pressing "back" on the login
    // screen will NOT return here.
    Navigator.pushReplacementNamed(context, '/login');
  }
});
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.indigo,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          // A simple "logo" using an icon.
          Icon(
            Icons.medical_services_rounded,
            size: 100,
            color: Colors.white,
          ),
          SizedBox(height: 20),
          Text(
            'MediConnect',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your Doctor, Anywhere. Anytime.',
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
          SizedBox(height: 40),
          CircularProgressIndicator(color: Colors.white),
        ],
      ),
    ),
  );
}
}
