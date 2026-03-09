import 'package:flutter/material.dart';
//import '../quiz/quiz_screen.dart';
import './reading_detail_screen.dart';


class ReadingLessonsScreen extends StatelessWidget {
  const ReadingLessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFFDEFEF,
      ), // Matching the soft pinkish background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orange),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Mascot Header
            Image.asset(
              'assets/images/reading.png',
              height: 150,
            ), // Mascot from Screen 12
            const Text(
              "Lessons",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const Text("Reading", style: TextStyle(color: Colors.orangeAccent)),
            const SizedBox(height: 20),

            // Main White Content Card
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader("Category"),
                  const SizedBox(height: 15),
                  _buildHorizontalCategories(),

                  const SizedBox(height: 30),
                  _buildSectionHeader("Reading Topics"),
                  const Text(
                    "Pick a topic to start reading and practice",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 20),

                  // Grid of Topics
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.8,
                    children: [
                      _buildTopicCard(
                        context,
                        "Alphabets",
                        "50% Completed",
                        'assets/images/alphabets.png',
                        Colors.yellow[50]!,
                      ),
                      _buildTopicCard(
                        context,
                        "Numbers",
                        "10% Completed",
                        'assets/images/numbers.png',
                        Colors.green[50]!,
                      ),
                      _buildTopicCard(
                        context,
                        "Family & Friends",
                        "15% Completed",
                        'assets/images/friends.png',
                        Colors.blue[50]!,
                      ),
                      _buildTopicCard(
                        context,
                        "Tales",
                        "5% Completed",
                        'assets/images/tales.png',
                        Colors.purple[50]!,
                      ),
                      _buildTopicCard(
                        context,
                        "Sports",
                        "50% Completed",
                        'assets/images/sports.png',
                        Colors.red[50]!,
                      ),
                      _buildTopicCard(
                        context,
                        "Daily Routine",
                        "10% Completed",
                        'assets/images/routine.png',
                        Colors.teal[50]!,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Text(
          "View all",
          style: TextStyle(color: Colors.orange, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildHorizontalCategories() {
    final List<Map<String, dynamic>> categories = [
      {"name": "Nature", "img": 'assets/images/nature.png'},
      {"name": "Fantasy", "img": 'assets/images/fantasy.png'},
      {"name": "Science", "img": 'assets/images/science.png'},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage(categories[index]['img']),
                ),
                const SizedBox(height: 5),
                Text(
                  categories[index]['name'],
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
Widget _buildTopicCard(BuildContext context, String title, String progress, String img, Color bg) {
  return GestureDetector(
    onTap: () {
      // Navigates to the Detail Screen first so the user can read the passage
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReadingDetailScreen(topicTitle: title),
        ),
      );
    },
    child: Container(
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(img, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    progress,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
  );
  }
}
