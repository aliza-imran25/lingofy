import 'package:flutter/material.dart';
import 'signup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Learn Anytime, Anywhere",
      "desc":
          "Short and interactive lessons designed to fit into your busy schedule.",
      "image": "assets/images/onboarding1.png",
    },
    {
      "title": "Practice With AI",
      "desc":
          "Chat with our smart AI tutor for real-time corrections and confidence building.",
      "image": "assets/images/onboarding2.png",
    },
    {
      "title": "Fun Quizzes & Rewards",
      "desc":
          "Test your knowledge with quick quizzes and earn streaks, badges, and XP.",
      "image": "assets/images/onboarding3.png",
    },
    {
      "title": "Track Your Progress",
      "desc":
          "Monitor your learning journey with detailed stats and achieve your daily goals.",
      "image": "assets/images/onboarding4.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemCount: _onboardingData.length,
              itemBuilder: (context, index) => OnboardContent(
                title: _onboardingData[index]['title']!,
                desc: _onboardingData[index]['desc']!,
                image: _onboardingData[index]['image']!,
              ),
            ),
          ),

          // Bottom section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              children: [
                // Dots indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _onboardingData.length,
                    (index) => buildDot(index),
                  ),
                ),

                const SizedBox(height: 30),

                // Buttons row
                Row(
                  children: [
                    if (_currentIndex < _onboardingData.length - 1)
                      TextButton(
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignupScreen(),
                          ),
                        ),
                        child: const Text(
                          "Skip",
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      )
                    else
                      const SizedBox(width: 80), // Empty space for alignment

                    const Spacer(),

                    // Next button (same text always)
                    SizedBox(
                      width: 100, // Fixed width for consistent button size
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF8C42),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          if (_currentIndex == _onboardingData.length - 1) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignupScreen(),
                              ),
                            );
                          } else {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: const Text(
                          "Next", // Always "Next" text
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDot(int index) {
    return Container(
      height: 8,
      width: 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentIndex == index
            ? const Color(0xFFFF8C42)
            : Colors.grey[300],
      ),
    );
  }
}

class OnboardContent extends StatelessWidget {
  final String title, desc, image;
  const OnboardContent({
    super.key,
    required this.title,
    required this.desc,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            height: 300,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.image, size: 80, color: Colors.grey),
              );
            },
          ),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D2D2D),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
