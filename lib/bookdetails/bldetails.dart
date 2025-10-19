import 'package:flutter/material.dart';
import 'package:login/bookdetails/ChapterPage.dart';

class ChapterListPage extends StatefulWidget {
  @override
  _ChapterListPageState createState() => _ChapterListPageState();
}

class _ChapterListPageState extends State<ChapterListPage> {
  List<Map<String, dynamic>> chapters = [
    {
      "number": "#1",
      "title": "INTRO",
      "coins": 0,
      "content":
          "“พี่เพ้นท์ครับ ผมชอบพี่ครับ! รับผมเป็นเมียพี่เถอะ แล้วผมจะเป็นเมียที่ดี ยอมพลีถวายให้พี่ตั้งแต่คืนแรกเลยครับ” กึก! “พูดบ้าอะไร ไอ้เด็กแก่แดด!” “พี่เพ้นท์ หนาวคิดถึงพี่จังเลย ขอกุ๊บหน่อยสิ” “อะ..ออกไปเลยนะไอ้เด็กหื่น!!” “พี่เพ้นท์ ผึ่ง!!” “ผึ่งยังไงอะไร ไม่เห็นมี” “ผึ่งจริงๆ” “ไหนล่ะ” “นี่ไง ผึ่ง...ผึ่งรู้ว่ารักผู้ชายชื่อพี่เพ้นท์” “…………!!” “สรุปว่าไง อยากเป็นหมอหรืออยากเป็นโรคจิต” “อยากเป็นเมียพี่มากกว่า” “หนาว..จะทำอะไร” “แล้วพี่อยากทำอะไรล่ะ หนาวก็อยากทำแบบนั้นแหละ” “ท้ายทาย?” “แล้วแต่จะคิด” “หนีดี แน่ใจนะว่าถ้าพี่อยากจะทำอะไร เราก็จะทำแบบนั้น” “นะ..แน่ซะยิ่งกว่าแน่อีก” “หึหึ ดี” “พะ..พี่เพ้นท์ ยะ..อย่าเกลี้ยง” “ไหนใครเกลี้ยงน้อง ไม่เห็นมีเลย” “พี่เพ้นท์....อือออ”"
    },
    {
      "number": "#2",
      "title": "บทนำ",
      "coins": 0,
      "content":
          "โฮ่ง!โฮ่ง!โฮ่ง!เสียงร้องของสัตว์ดุร้ายที่เขาแสนกลัว เท่าดังกึกก้องทำเอาเด็กร่างเล็กถึงกับตกใจสุดขีดด้วยความกลัว จนตัวสั่นเทาอย่างไม่อาจควบคุม ยิ่งเห็นสายตาคู่ดูดันของมันจับจ้องมาที่ตัวเขาก็ทำเด็กน้อยอกสั่นขวัญแขวนจนร้องไห้ ไหนจะเขี้ยวคมที่เพียงแค่ได้เห็นก็จินตนาการได้ถึงความเจ็บปวดหากมันวิ่งเข้ามาฝังเขี้ยวคมลธบนผิวอ่อนนุ่มของเขาเนื้อของเขาคงหลุดติดปากมันไปแน่แท้ เด็กน้อยคิดเช่นนั้นฮึ่ก ออกไปนะ ฮึก ออกไป อย่าเข้ามา!ประสาทสัมผัสทุกส่วนตื่นตัวระวังภัย แต่แข้งขากลับสันระริกไม่มีแม้แต่เรี่ยวแรงที่จะก้าวหนีจึงทำได้เพียงยืนตรึงอยู่กับที่ ปากเล็กตะโกนไล่สุนัขตัวโตตรรหน้าด้วยเสียงสั่นเทาไม่ต่างจากร่างกาย แต่ดูแล้วสุนัขตัวนี้ไม่มีทีท่าที่จะกลัวหรือถอยห่างตามที่เขาพูดไล่เลย มิหนำซ้ำซ้ำมันยังขยับก้าวเข้ามาหาเขาเรื่อย ๆ โฮ่ง!โฮ่ง!คุงหมา อย่ากัดผมนะ ฮึก ผมกลัว ช่วยด้วย!!โฮ่ง!โฮ่ง!พรึ่บโอ๊ยย ฮื้ออ คุงหมาอย่าเข้ามานะ อีก แม่ฮะ แม่อยู่ไหน ช่วยด้วย!"
    },
    {
      "number": "#3",
      "title": "ตอนที่ 1 จุดหมายรัก ",
      "coins": 0,
      "content": "เนื้อหาตอนที่ 1 ..."
    },
    {
      "number": "#4",
      "title": "ตอนที่ 2 หัวใจนำทาง ",
      "coins": 0,
      "content": "เนื้อหาตอนที่ 2 ..."
    },
    {
      "number": "#5",
      "title": "ตอนที่ 3 ว่าที่สามีในอนาคต ",
      "coins": 0,
      "content": "เนื้อหาตอนที่ 3 ..."
    },
    {
      "number": "#6",
      "title": "ตอนที่ 4 คำของจากลมหนาว ",
      "coins": 3,
      "content":
          "เสียงเห่ากรรโชกของสุนัขตัวโตดังก้องในอากาศ เด็กน้อยเบิกตากว้างด้วยความตื่นตระหนก น้ำตาหยดใสไหลอาบแก้ม ความหวาดกลัวแล่นพล่านไปทั่วร่างจนขาสั่นแทบยืนไม่อยู่พรึ่บ!ร่างเล็กหงายหลังล้มลงกับพื้นอย่างไม่ทันตั้งตัว ฝุ่นฟุ้งกระจายรอบกาย เขาพยายามถดตัวหนีอย่างทุลักทุเล แต่มือเล็ก ๆ ที่สั่นระริกกลับไร้เรี่ยวแรงพอจะยันตัวเองให้ลุกขึ้นได้ฮึก...คุงหมา...ฮึก...อย่าเข้ามา... เสียงสะอื้นปะปนกับเสียงร้องขอความช่วยเหลือ ร่างเล็กกอดตัวเองแน่น หลับตาปี๋รอรับชะตากรรมทว่า...แทนที่ความเจ็บปวดจากเขี้ยวคมจะมาถึง กลับเป็นสัมผัสอุ่น ๆ ที่แตะลงบนแขนเล็ก เด็กชายสะดุ้งเฮือก ก่อนจะค่อย ๆ ลืมตาขึ้นมองอย่างกล้า ๆ กลัว ๆ“เอ๋...?”สุนัขตัวโตที่เขาหวาดกลัว กำลังใช้จมูกดุนแขนของเขาเบา ๆ ดวงตาสีน้ำตาลเข้มที่เมื่อครู่ดูดุดัน บัดนี้กลับเต็มไปด้วยความสงสัยปนเอ็นดู มันเอนหัวเล็กน้อยก่อนจะแลบลิ้นเลียมือเล็กของเขาเบา ๆ อย่างเป็นมิตรคุงหมา...ไม่กัด? เด็กน้อยพึมพำเสียงแผ่ว หัวใจที่เคยเต้นระรัวด้วยความกลัว เริ่มสงบลงเล็กน้อยสุนัขตรงหน้าเห่าเบา ๆ ก่อนจะหมอบลงตรงหน้าเขา กระดิกหางไปมาเหมือนกำลังชวนเล่น เด็กชายกระพริบตาปริบ ๆ หัวใจที่เคยหวาดหวั่นค่อย ๆ คลายลง เปลี่ยนเป็นความประหลาดใจแทนนาย...ไม่ได้จะทำร้ายเราเหรอ?แทนคำตอบ สุนัขใช้จมูกดุนฝ่ามือเล็กของเขาเบา ๆ อีกครั้ง คล้ายกับกำลังบอกว่า ‘ไม่ต้องกลัวนะ’จากความหวาดกลัวเริ่มกลายเป็นความกล้า เด็กชายค่อย ๆ ยื่นมือไปแตะหัวเจ้าสุนัขตัวโตอย่างลังเล มันหลับตาพริ้ม ปล่อยให้มือเล็กลูบขนฟูของมันอย่างว่าง่ายและนั่น...อาจเป็นจุดเริ่มต้นของมิตรภาพที่เขาไม่คาดคิด"
    },
    {
      "number": "#7",
      "title": "ตอนที่ 5 ออแม ",
      "coins": 3,
      "content": "เนื้อหาตอนที่ 5 ..."
    },
    {
      "number": "#8",
      "title": "ตอนที่ 6 วิธีหยุดน้ำตา ",
      "coins": 3,
      "content": "เนื้อหาตอนที่ 6 ..."
    },
    {
      "number": "#9",
      "title": "ตอนที่ 7 รอยยุงกัด ",
      "coins": 3,
      "content": "เนื้อหาตอนที่ 6 ..."
    },
    {
      "number": "#10",
      "title": "ตอนที่ 8 แฟนกันห้าสิบเปอร์เซ็นต์ ",
      "coins": 3,
      "content": "เนื้อหาตอนที่ 6 ..."
    },
  ];

  Set<int> unlockedChapters = {0, 1, 2, 3, 4}; // ตอนที่ปลดล็อกฟรี
  int userCoins = 10; // จำนวนเหรียญของผู้ใช้

  void unlockChapter(int index, int cost) {
    if (userCoins >= cost) {
      setState(() {
        userCoins -= cost;
        unlockedChapters.add(index);
      });
      Navigator.pop(context); // ปิด Popup
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("ปลดล็อก '${chapters[index]["title"]}' แล้ว!")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("เหรียญไม่พอ กรุณาเติมเงิน")),
      );
    }
  }

  void showUnlockDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("ต้องการปลดล็อกตอนนี้?"),
        content: Text("ต้องใช้ ${chapters[index]["coins"]} เหรียญ"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("ยกเลิก"),
          ),
          ElevatedButton(
            onPressed: () => unlockChapter(index, chapters[index]["coins"]),
            child: Text("ชำระ"),
          ),
        ],
      ),
    );
  }

  void goToNextChapter(int currentIndex) {
    int nextIndex = currentIndex + 1;
    if (nextIndex < chapters.length) {
      if (unlockedChapters.contains(nextIndex)) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChapterPage(
              title: chapters[nextIndex]["title"]!,
              content: chapters[nextIndex]["content"]!,
              chapterIndex: nextIndex,
              chapters: chapters,
              unlockedChapters: unlockedChapters,
            ),
          ),
        );
      } else {
        showUnlockDialog(nextIndex);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          bool isUnlocked = unlockedChapters.contains(index);
          return ListTile(
            title: Text(chapters[index]["title"]!),
            trailing: isUnlocked
                ? null // ไม่แสดงอะไรเลย
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.monetization_on, color: Colors.amber),
                      SizedBox(width: 4),
                      Text("${chapters[index]["coins"]}"),
                      SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => showUnlockDialog(index),
                        child: Text("ชำระ"),
                      ),
                    ],
                  ),
            onTap: isUnlocked
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChapterPage(
                          title: chapters[index]["title"]!,
                          content: chapters[index]["content"]!,
                          chapterIndex: index,
                          chapters: chapters,
                          unlockedChapters: unlockedChapters,
                        ),
                      ),
                    );
                  }
                : () => showUnlockDialog(index),
          );
        },
      ),
    );
  }
}
