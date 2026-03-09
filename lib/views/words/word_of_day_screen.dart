import 'package:flutter/material.dart';

class WordOfDayScreen extends StatelessWidget {
  const WordOfDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF8), 
      appBar: AppBar(
        title: const Text(
          "Vocabulary",
          style: TextStyle(
            color: Color(0xFFFF8C42), 
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, 
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Word of the Day",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildFeaturedWordCard(),

            const SizedBox(height: 30),
            const Text(
              "Recently Learned",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            
            _buildHardcodedWordBank(),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedWordCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF8C42), Color(0xFFFFA726)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF8C42).withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Column(
        children: [
          Text(
            "사랑해",
            style: TextStyle(
              fontSize: 42,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "(Saranghae)",
            style: TextStyle(fontSize: 18, color: Colors.white70),
          ),
          SizedBox(height: 15),
          Divider(color: Colors.white30),
          SizedBox(height: 15),
          Text(
            "I Love You",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHardcodedWordBank() {
    // List of data to simulate database records
    final List<Map<String, String>> words = [
      {"word": "친구", "rom": "Chingu", "mean": "Friend"},
      {"word": "학교", "rom": "Hakgyo", "mean": "School"},
      {"word": "물", "rom": "Mul", "mean": "Water"},
      {"word": "음식", "rom": "Eumsik", "mean": "Food"},
      {"word": "감사합니다", "rom": "Gamsahamnida", "mean": "Thank you"},
    ];

    return Column(
      children: words.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03), 
                blurRadius: 10,
              )
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFFFE0B2),
                child: Text(
                  item['word']![0],
                  style: const TextStyle(
                    color: Color(0xFFFF8C42), 
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['word']!,
                      style: const TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${item['rom']} • ${item['mean']}",
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.volume_up, color: Color(0xFFFF8C42)),
            ],
          ),
        );
      }).toList(),
    );
  }
}