import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:confetti/confetti.dart'; // นำเข้าแพ็คเกจ Confetti
import 'dart:math';

class CommentRatingWidget extends StatefulWidget {
  @override
  _CommentRatingWidgetState createState() => _CommentRatingWidgetState();
}

class _CommentRatingWidgetState extends State<CommentRatingWidget> {
  double _rating = 0;
  TextEditingController _commentController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  
  // สร้าง Controller สำหรับ Confetti
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _submitComment() {
    print("Rating: $_rating");
    print("Comment: ${_commentController.text}");
    print("Name: ${_nameController.text}");

    // เล่นเอฟเฟกต์พลุ
    _confettiController.play();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ระบบให้คะแนน
              Center(
                child: RatingBar.builder(
                  initialRating: _rating,
                  minRating: 1,
                  itemSize: 40,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemBuilder: (context, _) => Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                ),
              ),
              SizedBox(height: 20),

              // กล่องแสดงความคิดเห็น
              TextField(
                controller: _commentController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'เพิ่มความคิดเห็นที่นี่..',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),

              // ไอคอนอิโมจิ & ช่องกรอกชื่อ
              // Row(
              //   children: [
              //     IconButton(
              //       icon: Icon(Icons.emoji_emotions_outlined, size: 28),
              //       onPressed: () {
              //         // เพิ่มฟังก์ชันสำหรับอิโมจิที่นี่ (ถ้าต้องการ)
              //       },
              //     ),
              //     SizedBox(width: 10),
              //     Expanded(
              //       child: TextField(
              //         controller: _nameController,
              //         decoration: InputDecoration(
              //           hintText: 'ชื่อ',
              //           border: OutlineInputBorder(
              //             borderRadius: BorderRadius.circular(20),
              //           ),
              //           contentPadding: EdgeInsets.symmetric(horizontal: 15),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              SizedBox(height: 20),

              // ปุ่มส่งความคิดเห็น
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 0, 203, 195),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: _submitComment,
                  child: Text(
                    'ส่งความคิดเห็น',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),

        // วิดเจ็ต Confetti
        ConfettiWidget(
          confettiController: _confettiController,
          blastDirection: -pi / 2, // ให้พลุพุ่งขึ้นบน
          emissionFrequency: 0.05, // ความถี่ของพลุ
          numberOfParticles: 20, // จำนวนพลุ
          gravity: 0.3, // แรงโน้มถ่วงของพลุ
        ),
      ],
    );
  }
}
