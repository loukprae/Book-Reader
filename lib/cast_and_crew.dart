import 'package:flutter/material.dart';
import 'package:login/bookdetails/book.dart';

class CastAndCrewPage extends StatelessWidget {
  final List<String> castImages = [
    'assets/images/character1.jpg',
    'assets/images/charecter2.jpg',
  ];
  final List<BookModel> year = charecterImage;// ✅ ข้อมูลชื่อที่ต้องการแสดง

  CastAndCrewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'แนะนำตัวละคร',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 5),
          Center(
            child: SizedBox(
              height: 150, // ✅ เพิ่มความสูงรองรับชื่อ
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: castImages.length,
                itemBuilder: (BuildContext context, int index) {
                  final String imagePath = castImages[index];
                  final String? characterName =
                      year[index].year; // ✅ ดึงชื่อจาก `year`

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child:
                        castcard(imagePath, characterName!), // ✅ ส่งชื่อเข้าไป
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget castcard(String imagePath, String characterName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipOval(
          child: Image.asset(
            imagePath,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              print("Error loading image: $error");
              return Image.asset('assets/images/fallback.jpg',
                  width: 80, height: 80);
            },
          ),
        ),
        SizedBox(height: 5),
        SizedBox(
          width: 90, // ✅ จำกัดความกว้างไม่ให้ชื่อเกิน
          child: Text(
            characterName, // ✅ แสดงชื่อ
            maxLines: 2,
            textAlign: TextAlign.center, // ✅ จัดข้อความให้อยู่ตรงกลาง
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
