import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:async'; // ใช้สำหรับ auto scroll

class CustomCardThumbnail extends StatefulWidget {
  const CustomCardThumbnail({super.key});

  @override
  State<CustomCardThumbnail> createState() => _CustomCardThumbnailState();
}

class _CustomCardThumbnailState extends State<CustomCardThumbnail> {
  final PageController pageController =
      PageController(initialPage: 0, viewportFraction: 0.9);
  int currentPage = 0;
  Timer? _timer;

  final List<String> imagePaths = [
    'assets/images/foryou1.jpg',
    'assets/images/foryou2.jpg',
    'assets/images/foryou3.jpg',
    'assets/images/foryou4.jpg',
    'assets/images/foryou5.jpg',
    'assets/images/foryou6.jpg',
    'assets/images/foryou7.jpg',
    'assets/images/foryou8.jpg',
    'assets/images/foryou9.jpg',
    'assets/images/foryou10.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (pageController.hasClients) {
        int nextPage = (currentPage + 1) % imagePaths.length;
        pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // หยุด Timer เมื่อ Widget ถูก dispose
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.5,
          child: PageView.builder(
            controller: pageController,
            itemCount: imagePaths.length,
            onPageChanged: (int page) {
              setState(() {
                currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(imagePaths[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        SmoothPageIndicator(
          controller: pageController, // ควบคุมตัว indicator ให้ตรงกับ PageView
          count: imagePaths.length,
          effect: ExpandingDotsEffect(
            dotHeight: 8,
            dotWidth: 8,
            activeDotColor: Colors.blue,
            dotColor: Colors.grey,
            expansionFactor: 2, // จุด active จะใหญ่ขึ้น
          ),
        ),
      ],
    );
  }
}
