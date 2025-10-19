import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:login/DoneScreen.dart';
import 'package:login/home1.dart';
// import 'package:login/home1.dart';

class QrCreatePage extends StatefulWidget {
  const QrCreatePage({super.key});

  @override
  State<QrCreatePage> createState() => _QrCreatePageState();
}

class _QrCreatePageState extends State<QrCreatePage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(''),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BarcodeWidget(
                  data: controller.text,
                  barcode: Barcode.qrCode(),
                  color: Colors.black,
                  width: 200,
                  height: 200,
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Expanded(child: buildTextField(context)),
                    SizedBox(
                      width: 12,
                    ),
                    FloatingActionButton(
                      backgroundColor: Color.fromARGB(255, 0, 203, 195),
                      child: Icon(
                        Icons.done,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        {
                          Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => DonescreenPage()),
                        );

                        Future.delayed(Duration(seconds: 3), () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Home1Page()),
                          );
                        });
                        };
                      },
                    )
                  ],
                ),
              ],
            ),
          ),
        ));
  }

   Widget buildTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Text(
          "สแกน QR เพื่อชำระเงิน",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        SizedBox(height: 10,),
        Text(
          "ในกรณีที่ท่านเปิดหน้าจอน้าด้วยอุปกรณ์มือถือสามารถชำระเงินได้ตามเงื่อนไขต่อไปนี้",
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        SizedBox(height: 10,),
        Text(
          "1. เซฟภาพหน้าจอ",
          style: TextStyle(color: Colors.black87, fontSize: 16),
        ),
        Text(
          "2. เปิดแอพธนาคารของท่าน",
          style: TextStyle(color: Colors.black87, fontSize: 16),
        ),
        Text(
          "3. เลือกเมนูสแกน QR",
          style: TextStyle(color: Colors.black87, fontSize: 16),
        ),
        Text(
          "4. กดปุ่มรูปภาพ เพื่อเลืกรูปหน้าจอ QR ที่จับภาพไว้",
          style: TextStyle(color: Colors.black87, fontSize: 16),
        ),
      ],
    );
  }
}
