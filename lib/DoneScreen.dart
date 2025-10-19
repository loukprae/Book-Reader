import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DonescreenPage extends StatelessWidget {
  const DonescreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,  // จัดให้อยู่กลาง
          crossAxisAlignment: CrossAxisAlignment.center,  // จัดให้อยู่กลาง
          children: [
            // แอนิเมชัน Lottie
            Lottie.asset('assets/done.json',
            height: 300, width: 300),
            const SizedBox(height: 20),  // ช่องว่างระหว่างแอนิเมชันและข้อความ
            // ข้อความที่แสดงด้านล่าง
            const Text(
              "การเติมคอยน์เสร็จสมบูรณ์!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
