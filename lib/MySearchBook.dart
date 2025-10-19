import 'package:flutter/material.dart';

class MySearchDelegate extends SearchDelegate {
  List<String> searchresults = [
    'Getting Started With Python',
    'ขันทีเคียงบัลลังก์',
    'My First Love',
    'Latte',
    'Mocha',
    "King of Engineer",
    "หนังสือที่ไม่มีเรื่องราว",
    "เด็กไทยใจเป็นหนึ่ง",
    "นิทานเวตาล",
    "msn รุ่นพี่คนโปรด",
    "ไม่รักก็ไม่รัก",
    "ล่ามรักอาจารย์หมอ",
    "HTML5 JavaScript +CSS",
    "Flutter&Dart",
    "SQL Server2019",
    "Visual C# 2010",
    "ภาษา C",
    "ภาษา C++",
    "Network Security",
    "Computer Network",
    "ปัญญาประดิษฐ์",
    "Data Science form Scrath",
  ];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () {
            if (query.isEmpty) {
              close(context, null);
            }
          },
          icon: const Icon(Icons.clear)),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          close(context, null);
        },
        icon: const Icon(Icons.arrow_back));
  }

  @override
  Widget buildResults(BuildContext context) {
    return Center(
        child: Text(query,
            style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold)));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> suggestions = searchresults.where(((element) {
      final result = element.toLowerCase();
      final input = query.toLowerCase();

      return result.contains(input);
    })).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];

        return ListTile(
          title: Text(suggestion),
          onTap: () {
            query = suggestion;

            showResults(context);
          },
        );
      },
    );
  }
}
