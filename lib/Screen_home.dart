import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:login/login.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // เปลี่ยนให้แสดง SplashScreen ก่อน
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // แสดง Splash Screen ประมาณ 3 วินาที
    Future.delayed(const Duration(milliseconds: 50), () {
      FlutterNativeSplash.remove(); // เอา Splash Screen ออก
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // กำหนดสีพื้นหลังให้เหมือน splash
      body: Center(
        child: Container(
          height: MediaQuery.of(context).size.height / 2.5, // ขนาดของภาพ
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/home.png'), // รูป Splash Screen
              fit: BoxFit.contain, // ให้ภาพไม่ถูกบีบ
            ),
          ),
        ),
      ),
    );
  }
}
