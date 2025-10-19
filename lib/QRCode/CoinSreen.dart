import 'package:flutter/material.dart';
import 'package:login/QRCode/qr_create_page.dart';

void main() {
  runApp(const CoinsreenPage());
}

class CoinsreenPage extends StatelessWidget {
  const CoinsreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CoinTopUpScreen(),
    );
  }
}

class CoinTopUpScreen extends StatelessWidget {
  const CoinTopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        title: const Text("เติมคอยน์"),
        centerTitle: true,
        leading: const SizedBox(),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // แสดงจำนวนคอยน์ที่มี
            Row(
              children: [
                const Text(
                  "เมพคอยน์ของฉัน : ",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const Text(
                  "10.05",
                  style: TextStyle(color: Colors.amber, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.monetization_on, color: Colors.amber, size: 20), // ไอคอนเหรียญ
              ],
            ),
            const SizedBox(height: 20),

            // รายการแพ็กเกจคอยน์
            Expanded(
              child: ListView(
                children: [
                  coinPackageItem("24 คอยน์", "35 บาท", context),
                  coinPackageItem("48 คอยน์", "69 บาท", context),
                  coinPackageItem("69 คอยน์", "99 บาท", context),
                  coinPackageItem("153 คอยน์", "219 บาท", context),
                  coinPackageItem("244 คอยน์", "349 บาท", context),
                  coinPackageItem("405 คอยน์", "579 บาท", context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget coinPackageItem(String coinText, String priceText, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.monetization_on, color: Colors.amber, size: 40), // ไอคอนเหรียญ
              const SizedBox(width: 10),
              Text(
                coinText,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              // เปลี่ยนเป็นการนำไปสู่หน้าถัดไป
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QrCreatePage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              priceText,
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
