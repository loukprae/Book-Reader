import 'package:flutter/material.dart';

class CommentList extends StatelessWidget {
  final List<Map<String, dynamic>> comments = [
    {
      'username': 'แยมขนมปัง',
      'profileImage': 'assets/user1.png',
      'rating': 4.5,
      'comment': 'MY FIRST LOVE น้องหมอคนนี้ ขอเป็นเมียพี่ได้ไหมครับ'
    },
    {
      'username': 'น้องพีช',
      'profileImage': 'assets/user2.png',
      'rating': 5.0,
      'comment': 'เรื่องนี้คือดีมาก อ่านแล้วใจฟูสุด ๆ'
    },
    {
      'username': 'บอสใหญ่',
      'profileImage': 'assets/user3.png',
      'rating': 4.0,
      'comment': 'เนื้อเรื่องสนุก น่าติดตาม พระเอกหล่อมาก!'
    },
    {
      'username': 'แพม',
      'profileImage': 'assets/user3.png',
      'rating': 4.0,
      'comment': 'เนื้อเรื่องสนุก น่าติดตาม พระเอกหล่อมาก!'
    },
    {
      'username': 'จอย',
      'profileImage': 'assets/user3.png',
      'rating': 4.0,
      'comment': 'เนื้อเรื่องสนุก น่าติดตาม พระเอกหล่อมาก!'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(), // ปิดการเลื่อนใน ListView
      itemCount: comments.length,
      itemBuilder: (context, index) {
        final comment = comments[index];

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // รูปโปรไฟล์ของผู้ใช้
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(comment['profileImage']),
              ),
              SizedBox(width: 10),

              // ส่วนของชื่อผู้ใช้ + คะแนน + คอมเมนต์
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // ชื่อผู้ใช้
                        Text(
                          comment['username'],
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        // ไอคอนดาว + คะแนน
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 5),
                            Text(
                              '${comment['rating']}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 5),

                    // คอมเมนต์จากผู้ใช้
                    Text(
                      comment['comment'],
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
