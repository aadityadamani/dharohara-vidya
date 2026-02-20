import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const DharoharaVidyaApp());
}

class DharoharaVidyaApp extends StatelessWidget {
  const DharoharaVidyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dharohara Vidya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: child,
        );
      },
      home: const SplashScreen(),
    );
  }
}

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}

class ChapterListScreen extends StatelessWidget {
  const ChapterListScreen({super.key});

  final List<Map<String, dynamic>> chapters = const [
    {"number": 1, "title": "Arjuna Vishada Yoga", "shlokas": 47},
    {"number": 2, "title": "Sankhya Yoga", "shlokas": 72},
    {"number": 3, "title": "Karma Yoga", "shlokas": 43},
    {"number": 4, "title": "Jnana Karma Sanyasa Yoga", "shlokas": 42},
    {"number": 5, "title": "Karma Sanyasa Yoga", "shlokas": 29},
    {"number": 6, "title": "Dhyana Yoga", "shlokas": 47},
    {"number": 7, "title": "Jnana Vijnana Yoga", "shlokas": 30},
    {"number": 8, "title": "Akshara Brahma Yoga", "shlokas": 28},
    {"number": 9, "title": "Raja Vidya Raja Guhya Yoga", "shlokas": 34},
    {"number": 10, "title": "Vibhuti Yoga", "shlokas": 42},
    {"number": 11, "title": "Vishvarupa Darshana Yoga", "shlokas": 55},
    {"number": 12, "title": "Bhakti Yoga", "shlokas": 20},
    {"number": 13, "title": "Kshetra Kshetrajna Vibhaga Yoga", "shlokas": 35},
    {"number": 14, "title": "Gunatraya Vibhaga Yoga", "shlokas": 27},
    {"number": 15, "title": "Purushottama Yoga", "shlokas": 20},
    {"number": 16, "title": "Daivasura Sampad Vibhaga Yoga", "shlokas": 24},
    {"number": 17, "title": "Shraddhatraya Vibhaga Yoga", "shlokas": 28},
    {"number": 18, "title": "Moksha Sanyasa Yoga", "shlokas": 78},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dharohara Vidya",
          style: const TextStyle(
            fontFamily: 'Tangerine',
            fontSize: 38, // needs larger size (Tangerine is decorative)
            fontWeight: FontWeight.w400,
            height: 1,
            color: Color(0xFF983130),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: chapters.length,
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Center(
            child: Image.asset(
              'assets/images/divider.png',
              width: 180, // adjust size here
            ),
          ),
        ),
        itemBuilder: (context, index) {
          final chapter = chapters[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ShlokaListScreen(
                      chapterNumber: chapter["number"],
                      chapterTitle: chapter["title"],
                      shlokaCount: chapter["shlokas"],
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    chapter["title"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      color: Color(0xFF983130),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Chapter ${chapter["number"]} · ${chapter["shlokas"]} Shlokas",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFFAD5958),
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ShlokaListScreen extends StatelessWidget {
  final int chapterNumber;
  final String chapterTitle;
  final int shlokaCount;

  const ShlokaListScreen({
    super.key,
    required this.chapterNumber,
    required this.chapterTitle,
    required this.shlokaCount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18,
            color: Color(0xFFAD5958),
          ),
          onPressed: () => Navigator.pop(context),
        ),

        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              chapterTitle,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF983130),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "Chapter $chapterNumber",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFFAD5958),
              ),
            ),
          ],
        ),
      ),
      body: ListView.separated(
        itemCount: shlokaCount,
        separatorBuilder: (_, __) => const Divider(
          height: 0,
          thickness: 0.1,
          color: Color(0xFFAD5958), // your muted red
        ),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              "Shloka ${index + 1}",
              style: const TextStyle(fontSize: 16,color: Color(0xFFAD5958),fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Color(0xFFAD5958),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ShlokaReaderScreen(
                    chapterNumber: chapterNumber,
                    initialShloka: index + 1,
                    chapterTitle: chapterTitle,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ShlokaReaderScreen extends StatefulWidget {
  final int chapterNumber;
  final int initialShloka;
  final String chapterTitle; 

  const ShlokaReaderScreen({
    super.key,
    required this.chapterNumber,
    required this.initialShloka,
    required this.chapterTitle,
  });

  @override
  State<ShlokaReaderScreen> createState() => _ShlokaReaderScreenState();
}

class _ShlokaReaderScreenState extends State<ShlokaReaderScreen> {
  List<dynamic> shlokas = [];
  bool isLoading = true;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialShloka - 1;
    loadChapter();
  }

  Future<void> loadChapter() async {
    final String jsonString = await rootBundle.loadString(
        'assets/content/chapter_${widget.chapterNumber}.json');

    final data = json.decode(jsonString);
    shlokas = data['shlokas'];

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18,
            color: Color(0xFFAD5958),
          ),
          onPressed: () => Navigator.pop(context),
        ),

        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.chapterTitle,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF983130),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "Chapter ${widget.chapterNumber} · Shloka ${currentIndex + 1}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFFAD5958),
              ),
            ),
          ],
        ),
      ),
      body: PageView.builder(
        controller: PageController(initialPage: widget.initialShloka - 1),
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemCount: shlokas.length,
        itemBuilder: (context, index) {
          final shloka = shlokas[index];

          return Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    shloka['sanskrit'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'NotoSerifDevanagari',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF983130),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    shloka['transliteration'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFFAD5958),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),

                  Center(
                    child: Image.asset(
                      'assets/images/divider.png',
                      width: 200, // adjust if needed
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(
                    shloka['explanation'],
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF983130),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}