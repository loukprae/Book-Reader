import 'package:flutter/material.dart';
import 'package:login/bookdetails/book.dart';

class ComputingPage extends StatefulWidget {
  const ComputingPage({super.key});

  @override
  State<ComputingPage> createState() => _ComputingPageState();
}

class _ComputingPageState extends State<ComputingPage> {
  final PageController pageController = PageController(viewportFraction: 0.3);
  int currentPage = 0;

  final List<String> imagePaths = [
    'assets/images/computer1.jpg',
    'assets/images/computer2.jpg',
    'assets/images/computer3.jpg',
    'assets/images/computer4.png',
    'assets/images/computer5.jpg',
    'assets/images/computer6.jpg',
    'assets/images/computer7.jpg',
    'assets/images/computer8.jpg',
    'assets/images/computer9.jpg',
    'assets/images/computer10.jpg',
  ];
  final List<BookModel> books = booknamesImages;
  final List<BookModel> year = author;
  final List<BookModel> bookrating = ratingImage;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height:
              MediaQuery.of(context).size.height * 0.4, // เพิ่มความสูงให้พอดี
          child: PageView.builder(
            scrollDirection: Axis.horizontal,
            controller: pageController,
            itemCount: imagePaths.length,
            onPageChanged: (int page) {
              // setState(() {
              //   currentPage = page;
              // });
            },
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 200,
                    width: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      image: DecorationImage(
                        image: AssetImage(imagePaths[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(
                      height: 8), // เพิ่มระยะห่างระหว่างรูปกับข้อความ
                  Container(
                    width: 140,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          books[index].bookname ?? "Unknown",
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          year[index].year ?? "Unknown",
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Container(
                          width: 160, // กำหนดขนาดให้พอดีกับ UI
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .spaceBetween, // ✅ จัดให้เลขไปอยู่ทางขวา
                            children: [
                              const SizedBox(width: 5), // ระยะเผื่อด้านซ้าย
                              Spacer(), // ✅ ดันให้ตัวเลขไปด้านขวา
                              Text(
                                bookrating[index].bookrating ?? "Unknown",
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(
                                  width: 3), // ✅ ระยะห่างระหว่างตัวเลขกับดาว
                              const Icon(
                                Icons.star,
                                size: 14,
                                color: Colors.yellow,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
