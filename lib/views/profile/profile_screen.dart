import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../settings/settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final user = userProvider.user;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            automaticallyImplyLeading: false, 
            title: const Text(
              "Profile", 
              style: TextStyle(color: Color(0xFFFF8C42), fontWeight: FontWeight.bold)
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: Color(0xFFFF8C42)),
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => const SettingsScreen())
                  );
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildHeader(user?.fullName ?? "Aliza Imran", user?.level ?? "Beginner"),
                
                const SizedBox(height: 30),

                // 2. Real Stats Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCircularStat("${user?.streak ?? 0}", "Day Streak", Colors.orange),
                      _buildCircularStat("${((user?.listeningProgress ?? 0.0) * 25).toInt()}/25", "Lessons", Colors.blue),
                      _buildCircularStat("${user?.totalXP ?? 0}", "Total XP", Colors.green),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // 3. Overall Progress Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Overall Learning Progress", 
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                      ),
                      const SizedBox(height: 15),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: (user?.totalXP ?? 0) / 1000, 
                          minHeight: 10,
                          backgroundColor: Colors.grey[200],
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFF8C42)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "${((user?.totalXP ?? 0) / 10).toInt()}% Complete", 
                          style: const TextStyle(color: Colors.grey, fontSize: 12)
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),

                // 4. Simple Data Tiles
                _buildSimpleTile("Daily Goal", "${user?.dailyGoalLimit ?? 15} minutes"),
                _buildSimpleTile("App Language", user?.selectedLanguage ?? "English"),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(String name, String level) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Color(0xFFFFE0B2),
          child: Icon(Icons.person, size: 60, color: Colors.white),
        ),
        const SizedBox(height: 15),
        Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(level, style: const TextStyle(color: Color(0xFFFF8C42), fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildCircularStat(String value, String label, Color color) {
    return Column(
      children: [
        Container(
          height: 70, width: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.3), width: 4),
          ),
          child: Center(
            child: Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color)),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildSimpleTile(String title, String trailing) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(trailing, style: const TextStyle(color: Color(0xFFFF8C42))),
        ],
      ),
    );
  }
}