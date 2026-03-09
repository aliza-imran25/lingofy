import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../providers/user_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../models/user_model.dart';
import '../quiz/quiz_screen.dart';
import './ai_tutor_screen.dart';
import './reading_lessons_screen.dart';

class HomeScreenComplete extends StatelessWidget {
  const HomeScreenComplete({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final user = userProvider.user;
    final firstName = user?.fullName.split(' ').first ?? 'Learner';

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF8),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Text(
              "Hi $firstName!",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2D2D2D)),
            ),
            const SizedBox(height: 5),
            Text("Ready to learn today?", style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            const SizedBox(height: 25),

            _buildDailyTaskCard(user),
            const SizedBox(height: 25),

            _buildPracticeCard(
              context,
              "Practice with AI",
              "Chat with our smart AI tutor for live practice",
              'assets/images/ai.png',
              const Color(0xFFE8EAF6),
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiTutorScreen())),
            ),
            const SizedBox(height: 15),
            _buildPracticeCard(
              context,
              "Quick Quiz",
              "Test your knowledge with 10 random questions",
              'assets/images/quiz.png',
              const Color(0xFFFFF3E0),
              () {
                context.read<QuizProvider>().loadQuickQuiz();
                Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen(category: "Quick Quiz")));
              },
            ),

            const SizedBox(height: 30),
            const Text("My Progress", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            _buildProgressList(context, user),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTaskCard(UserModel? user) {
    // Logic for daily task percentage
    final double taskProgress = (user != null && user.dailyGoalLimit > 0)
        ? (user.timeSpentToday / user.dailyGoalLimit).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0B2).withOpacity(0.3),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFFFF8C42).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text("Daily Goal", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              Image.asset('assets/images/task_book.png', height: 40),
            ],
          ),
          const SizedBox(height: 20),
          LinearPercentIndicator(
            lineHeight: 12,
            percent: taskProgress,
            progressColor: const Color(0xFFFF8C42),
            backgroundColor: Colors.white,
            barRadius: const Radius.circular(10),
            animation: true, // Visual feedback that it's working
          ),
          const SizedBox(height: 10),
          Text("${user?.timeSpentToday ?? 0} min / ${user?.dailyGoalLimit ?? 15} min"),
        ],
      ),
    );
  }

  Widget _buildProgressList(BuildContext context, UserModel? user) {
    return Column(
      children: [
        _buildProgressItem(context, "Listening", user?.listeningProgress ?? 0.0, Colors.orange, 'assets/images/listening.png', "listening"),
        _buildProgressItem(context, "Speaking", user?.speakingProgress ?? 0.0, Colors.red, 'assets/images/speaking.png', "speaking"),
        _buildProgressItem(context, "Reading", user?.readingProgress ?? 0.0, Colors.blue, 'assets/images/reading.png', "reading"),
        _buildProgressItem(context, "Writing", user?.writingProgress ?? 0.0, Colors.purple, 'assets/images/writing.png', "writing"),
      ],
    );
  }

  Widget _buildProgressItem(BuildContext context, String label, double percent, Color color, String img, String category) {
    return GestureDetector(
      onTap: () {
        if (category == "reading") {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingLessonsScreen()));
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen(category: category)));
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Image.asset(img, height: 50),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const Text("Real-time exercises", style: TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
            ),
            // CIRCULAR PROGRESS BAR
            CircularPercentIndicator(
              radius: 25.0,
              lineWidth: 5.0,
              percent: percent.clamp(0.0, 1.0),
              center: Text("${(percent * 100).toInt()}%", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
              progressColor: color,
              backgroundColor: color.withOpacity(0.1),
              circularStrokeCap: CircularStrokeCap.round,
              animation: true, // Animation confirms real-time data flow
              animateFromLastPercent: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPracticeCard(BuildContext context, String title, String sub, String iconPath, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(.05), blurRadius: 10)]),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(15)), child: Image.asset(iconPath, height: 40)),
            const SizedBox(width: 15),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey[600]))])),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}