import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/quiz_provider.dart';
import '../quiz/quiz_screen.dart';

class ReadingDetailScreen extends StatelessWidget {
  final String topicTitle;

  const ReadingDetailScreen({super.key, required this.topicTitle});

  @override
  Widget build(BuildContext context) {
    String content = "";
    String imageUrl = "";

    if (topicTitle.toLowerCase() == "alphabets") {
      imageUrl = 'assets/images/alphabets.png';
      content = "Hangul is the Korean writing system. It consists of 14 consonants and 10 vowels. "
          "The shapes of the consonants mimic the mouth's position during speech."
          "\n\nIt was created by King Sejong the Great in 1443 to make reading accessible to everyone.";
    } else if (topicTitle.toLowerCase() == "numbers") {
      imageUrl = 'assets/images/numbers.png';
      content = "Korean uses two sets of numbers: Native Korean and Sino-Korean. "
          "Sino-Korean numbers (일, 이, 삼...) are used for dates, money, and phone numbers."
          "\n\nNative Korean numbers are typically used for counting objects and expressing your age.";
    } else {
      content = "Detailed content for this lesson is currently under development. Check back soon!";
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Back Option: Returns to the Reading Lessons screen
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFFF8C42)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(topicTitle, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  imageUrl, 
                  height: 200, 
                  width: double.infinity, 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200, 
                    decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
                    child: const Icon(Icons.image, size: 50, color: Colors.grey)
                  ),
                ),
              ),
            const SizedBox(height: 25),
            Text(
              "Lesson: $topicTitle",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFFF8C42)),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Text(content, style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87)),
              ),
            ),
            const SizedBox(height: 20),

            // TAKE QUIZ BUTTON: Fetches 'reading' category from Firestore
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF8C42),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  // Resets provider state before starting
                  context.read<QuizProvider>().reset(); 
                  
                  // Navigates to QuizScreen to fetch all 'reading' questions
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QuizScreen(category: "reading"),
                    ),
                  );
                },
                child: const Text(
                  "TAKE QUIZ",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}