import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../dashboard/main_wrapper.dart';

class SetupWizard extends StatefulWidget {
  const SetupWizard({super.key});
  @override
  State<SetupWizard> createState() => _SetupWizardState();
}

class _SetupWizardState extends State<SetupWizard> {
  int _step = 0;
  String _selectedLanguage = "Korean";
  String _selectedLevel = "Beginner";
  int _selectedGoal = 20; // Default matches Figma Screen 10

  // Language Data for Screen 8
  final List<Map<String, String>> _languages = [
    {"name": "Korean", "flag": "🇰🇷"},
    {"name": "Japanese", "flag": "🇯🇵"},
    {"name": "English", "flag": "🇺🇸"},
    {"name": "Russian", "flag": "🇷🇺"},
    {"name": "German", "flag": "🇩🇪"},
    {"name": "French", "flag": "🇫🇷"},
    {"name": "Chinese", "flag": "🇨🇳"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: _step > 0 
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFFF8C42)),
              onPressed: () => setState(() => _step--),
            ) 
          : null,
        title: _buildStepIndicator(),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text(
                _getStepTitle(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF8C42),
                ),
              ),
              const SizedBox(height: 10),
              if (_step == 1) // Subtitle for Level screen
                const Text(
                  "Select the level of your knowledge about that language",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              const SizedBox(height: 40),
              Expanded(child: _buildStepContent()),
              
              // Next Button (Figma Orange Style)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF8C42),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: _handleNext,
                  child: Text(
                    _step == 2 ? "Finish" : "Next",
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  String _getStepTitle() {
    if (_step == 0) return "Choose the language\nyou want to learn";
    if (_step == 1) return "How much $_selectedLanguage\ndo you know?";
    return "Set your daily learning\ngoal";
  }

  Widget _buildStepIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Container(
          width: 60,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: index <= _step ? const Color(0xFFFF8C42) : Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }

  Widget _buildStepContent() {
    if (_step == 0) return _buildLanguageGrid();
    if (_step == 1) return _buildLevelSelection();
    return _buildGoalSelection();
  }

  // Screen 8 Content
  Widget _buildLanguageGrid() {
    return ListView.builder(
      itemCount: _languages.length,
      itemBuilder: (context, index) {
        final lang = _languages[index];
        bool isSelected = _selectedLanguage == lang['name'];
        return GestureDetector(
          onTap: () => setState(() => _selectedLanguage = lang['name']!),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: isSelected ? const Color(0xFFFF8C42) : Colors.grey[200]!),
              borderRadius: BorderRadius.circular(15),
              color: isSelected ? const Color(0xFFFF8C42).withValues(alpha:0.05) : Colors.white,
            ),
            child: Row(
              children: [
                Text(lang['flag']!, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 20),
                Text(lang['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        );
      },
    );
  }

  // Screen 9 Content
  Widget _buildLevelSelection() {
    final levels = ["Beginner", "Intermediate", "Advanced"];
    return Column(
      children: levels.map((lvl) {
        bool isSelected = _selectedLevel == lvl;
        return GestureDetector(
          onTap: () => setState(() => _selectedLevel = lvl),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              border: Border.all(color: isSelected ? const Color(0xFFFF8C42) : Colors.grey[200]!),
              borderRadius: BorderRadius.circular(15),
              color: isSelected ? const Color(0xFFFF8C42).withValues(alpha:0.05) : Colors.white,
            ),
            child: Center(
              child: Text(
                lvl,
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold,
                  color: isSelected ? const Color(0xFFFF8C42) : Colors.grey[600]
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // Screen 10 Content
  Widget _buildGoalSelection() {
    final goals = [15, 20, 25];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Choose how much time you can\ndedicate to learning each day",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 50),
        Column(
          children: goals.map((g) {
            bool isSelected = _selectedGoal == g;
            return GestureDetector(
              onTap: () => setState(() => _selectedGoal = g),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: [
                    Text(
                      "$g min",
                      style: TextStyle(
                        fontSize: isSelected ? 28 : 22,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? const Color(0xFFFF8C42) : Colors.grey[400],
                      ),
                    ),
                    if (isSelected)
                      Container(width: 80, height: 2, color: const Color(0xFFFF8C42), margin: const EdgeInsets.only(top: 5)),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Future<void> _handleNext() async {
    if (_step < 2) {
      setState(() => _step++);
    } else {
      // Final Step: Save to Firebase
      await context.read<UserProvider>().updateWizardData(
        _selectedLanguage,
        _selectedLevel,
        _selectedGoal,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainWrapper()),
      );
    }
  }
}