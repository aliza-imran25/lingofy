import 'package:flutter/material.dart';
import '../dashboard/main_wrapper.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    // Total possible score is 10 points per question
    final double percentage = score / (totalQuestions * 10);

    // Determine the UI state based on performance (Screens 24-26)
    String title;
    String message;
    int stars;
    Color primaryColor;
    String illustration; // Placeholder for your assets

    if (percentage >= 0.8) {
      title = "Excellent!";
      message =
          "You answered $totalQuestions out of $totalQuestions questions correctly!";
      stars = 3;
      primaryColor = const Color(0xFFFF8C42);
      illustration = 'assets/images/excellent.png'; // Figma Screen 26
    } else if (percentage >= 0.5) {
      title = "Congratulations";
      message = "You have completed the lesson successfully!";
      stars = 2;
      primaryColor = Colors.green;
      illustration = 'assets/images/congratulations.png'; 
    } else {
      title = "OOPS!";
      message =
          "You answered ${score ~/ 10} out of $totalQuestions questions correctly!";
      stars = 1;
      primaryColor = Colors.redAccent;
      illustration = 'assets/images/oops.png'; 
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Dynamic Title
              Text(
                title,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 20),

             
              Image.asset(
                illustration,
                height: 200,
                errorBuilder: (context, error, stackTrace) => Icon(
                  percentage < 0.5 ? Icons.sentiment_dissatisfied : Icons.stars,
                  size: 100,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 30),

          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    index < stars ? Icons.star : Icons.star_border,
                    color: Colors.yellow[700],
                    size: 45,
                  );
                }),
              ),
              const SizedBox(height: 20),

          
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2D2D2D),
                ),
              ),
              const SizedBox(height: 40),

            
              if (percentage < 0.5)
                _buildActionButton(
                  context,
                  "Try Again",
                  primaryColor,
                  () => Navigator.pop(context), 
                ),

              const SizedBox(height: 15),

              _buildActionButton(
                context,
                percentage >= 0.8 ? "Continue" : "Home Screen",
                percentage >= 0.5 ? primaryColor : Colors.grey[400]!,
                () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainWrapper()),
                  (route) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 0,
        ),
        onPressed: onTap,
        child: Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
