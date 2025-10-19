import 'package:flutter/material.dart';
import 'package:login/bookdetails/bldetails.dart';
import 'package:login/cast_and_crew.dart';
import 'package:login/coment/comment.dart';
import 'package:login/coment/rating.dart';

class BlBookPage extends StatelessWidget {
  const BlBookPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imagePaths = [
      'assets/images/foryou3.jpg',
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  foregroundDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  width: MediaQuery.of(context).size.height,
                  height: MediaQuery.of(context).size.height * 0.5,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(imagePaths[0]), fit: BoxFit.cover),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MY FIRST LOVE น้องหมอคนนี้',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600),
                              ),
                              Text(
                                'ขอเป็นเมียพี่ได้ไหมครับ',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 2,
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                'แยมขนมปัง',
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                '8.3',
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Icon(
                                Icons.star,
                                color: Colors.yellow,
                                size: 15,
                              )
                            ],
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildTag('Boylove'),
                          const SizedBox(
                            width: 10,
                          ),
                          buildTag('โรแมนติก'),
                          const SizedBox(
                            width: 10,
                          ),
                          buildTag('หมอ'),
                          const SizedBox(
                            width: 10,
                          ),
                          buildTag('แอบรัก'),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "ชีวิตสงบสุขของผมเป็นต้องจบสิ้นเพียงเพราะ 'ไอ้น้องหมอ' ตัวแสบที่ดันบอกว่าอยากเป็น 'เมีย' ผมตั้งแต่วันแรกที่เจอกัน!!",
                        style: TextStyle(
                          color: Colors.black,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      CastAndCrewPage(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'แนะนำเรื่อง',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              "ผมชื่อ ‘ลมหนาว’ ครับ เรียนแพทย์ปี 1 ผมเป็นเด็กน้อยน่ารักที่ดันตกหลุมรักผู้ชายสุดแสนจะ Perfect อย่าง ‘พี่เพ้นท์’ รุ่นพี่ที่ทำให้ผมใจเต้นแรงตั้งแต่แรกเห็น และผมก็บัญญัติกับตัวเองว่าจะเอาพี่เขามาเป็นสามีของผมให้ได้ ทว่ามันไม่ใช่เรื่องง่าย เพราะพี่เขาไม่มีท่าทีที่จะชอบผมกลับเลยแต่ไม่เป็นไร เพราะผมถือคติที่ว่า ถือดีเท่านั้นที่ครองโลก!! พี่เพ้นท์ครับ เตรียมตัวเตรียมใจมีเมียชื่อลมหนาวไว้ได้เลย…",
                              style: TextStyle(
                                color: Colors.black,
                                height: 1.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              'ตอนทั้งหมด',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              height: MediaQuery.of(context).size.height *
                                  0.7, // กำหนดความสูง
                              child: ChapterListPage(),
                            ),
                            SizedBox(height: 20),
                            Text(
                              'เพิ่มความคิดเห็น & ให้คะแนน',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w400),
                            ),
                            SizedBox(height: 20),
                            CommentRatingWidget(), // เรียกใช้ Widget ที่สร้างไว้
                            SizedBox(height: 20),
                            Text(
                              'ความคิดเห็น',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w400),
                            ),
                            CommentList(),
                            SizedBox(height: 10),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Column(
            children: [
              Expanded(child: Container()), // ดันปุ่มลงด้านล่าง
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  padding: EdgeInsets.only(bottom: 10, left: 30, right: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: MaterialButton(
                    minWidth: double.infinity,
                    height: 60,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChapterListPage(),
                        ),
                      );
                    },
                    color: Color.fromARGB(255, 0, 203, 195),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      'อ่านเลย',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10), // เพิ่มระยะห่างจากขอบล่าง
            ],
          )
        ],
      ),
    );
  }

  Widget buildTag(String title) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      decoration: BoxDecoration(
          color: const Color.fromARGB(255, 0, 203, 195),
          borderRadius: BorderRadius.circular(18)),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}
