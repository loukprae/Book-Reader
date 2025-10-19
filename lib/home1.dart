import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:login/MySearchBook.dart';
import 'package:login/QRCode/CoinSreen.dart';
import 'package:login/bookdetails/book.dart';
import 'package:login/categories/boylove.dart';
import 'package:login/categories/computing.dart';
import 'package:login/categories/lovenovel.dart';
import 'package:login/custom_card_thumbail.dart';
import 'package:login/main.dart';
import 'package:login/scrolling.dart';

class Home1Page extends StatefulWidget {
  const Home1Page({super.key});

  @override
  State<Home1Page> createState() => _Home1PageState();
}

class _Home1PageState extends State<Home1Page> {
  List<BookModel> foryouItemsList = List.of(forYouImages);
  PageController pageController =
      PageController(initialPage: 0, viewportFraction: 0.9);

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Hi User! ',
                          style: TextStyle(color: Colors.black, fontSize: 30),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end, // ชิดขวา
                          children: [
                            const Text(
                              "คอยน์ของฉัน : ",
                              style: TextStyle(
                                  color: Colors.black87, fontSize: 16),
                            ),
                            const Text(
                              "10.05",
                              style: TextStyle(
                                  color: Colors.amber,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.monetization_on,
                                color: Colors.amber, size: 20), // ไอคอนเหรียญ
                            SizedBox(
                              width: 4,
                            ),
                            Stack(
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      image: DecorationImage(
                                          image: NetworkImage(
                                              'https://cdn-icons-png.flaticon.com/512/219/219983.png'),
                                          fit: BoxFit.cover)),
                                ),
                              ],
                            ),
                            Positioned(
                                right: 2,
                                top: 2,
                                child: Container(
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.green),
                                  height: 10,
                                  width: 10,
                                )),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: () {
                                showSearch(
                                    context: context,
                                    delegate: MySearchDelegate());
                              },
                              icon: const Icon(Icons.search)),
                          const SizedBox(
                            width: 20,
                          ),
                          const Text(
                            'Search',
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CustomCardThumbnail(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 30),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'You may also like',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              'see all',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  ScrollingPage(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 30),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Technology and Computing',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  ComputingPage(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 30),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Boy Love',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  BoylovePage(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 30),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Love Novel',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black54,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  LovenovelPage(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: ExpandableFab.location,
      floatingActionButton: ExpandableFab(
          duration: const Duration(milliseconds: 500),
          distance: 150,
          type: ExpandableFabType.side,
          pos: ExpandableFabPos.right,
          children: [
            FloatingActionButton.small(
              backgroundColor: Color.fromARGB(
                  255, 0, 203, 195), // สีพื้นหลัง (เปลี่ยนตามต้องการ)
              foregroundColor: Colors.white, // สีไอคอน
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CoinTopUpScreen()),
                );
              },
              child: const Icon(Icons.wallet),
            ),
            FloatingActionButton.small(
              backgroundColor: Color.fromARGB(
                  255, 0, 203, 195), // สีพื้นหลัง (เปลี่ยนตามต้องการ)
              foregroundColor: Colors.white, // สีไอคอน
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home1Page()),
                );
              },
              child: const Icon(Icons.home),
            ),
            FloatingActionButton.small(
              backgroundColor: Color.fromARGB(
                  255, 0, 203, 195), // สีพื้นหลัง (เปลี่ยนตามต้องการ)
              foregroundColor: Colors.white, // สีไอคอน
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyApp()),
                );
              },
              child: const Icon(Icons.exit_to_app),
            ),
          ]),
    );
  }
}
