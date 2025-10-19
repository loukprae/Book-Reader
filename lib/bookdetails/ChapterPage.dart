import 'package:flutter/material.dart';

class ChapterPage extends StatefulWidget {
  final String title;
  final String content;
  final int chapterIndex;
  final List<Map<String, dynamic>> chapters;
  final Set<int> unlockedChapters;

  ChapterPage({
    required this.title,
    required this.content,
    required this.chapterIndex,
    required this.chapters,
    required this.unlockedChapters,
  });

  @override
  _ChapterPageState createState() => _ChapterPageState();
}

class _ChapterPageState extends State<ChapterPage> {
  void nextChapter() {
    int nextIndex = widget.chapterIndex + 1;
    if (nextIndex < widget.chapters.length && widget.unlockedChapters.contains(nextIndex)) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChapterPage(
            title: widget.chapters[nextIndex]["title"]!,
            content: widget.chapters[nextIndex]["content"]!,
            chapterIndex: nextIndex,
            chapters: widget.chapters,
            unlockedChapters: widget.unlockedChapters,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("กรุณาปลดล็อกตอนต่อไปก่อนอ่าน")),
      );
    }
  }

  void previousChapter() {
    int prevIndex = widget.chapterIndex - 1;
    if (prevIndex >= 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChapterPage(
            title: widget.chapters[prevIndex]["title"]!,
            content: widget.chapters[prevIndex]["content"]!,
            chapterIndex: prevIndex,
            chapters: widget.chapters,
            unlockedChapters: widget.unlockedChapters,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(widget.content, style: TextStyle(fontSize: 16.0)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (widget.chapterIndex > 0)
                  ElevatedButton(
                    onPressed: previousChapter,
                    child: Text("ตอนก่อนหน้า"),
                  ),
                if (widget.chapterIndex < widget.chapters.length - 1)
                  ElevatedButton(
                    onPressed: nextChapter,
                    child: Text("ตอนต่อไป"),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
