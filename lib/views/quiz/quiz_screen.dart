import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/user_provider.dart';
import '../../services/speech_service.dart';
import 'result_screen.dart';
//import '../../models/lesson_model.dart';

class QuizScreen extends StatefulWidget {
  final String category;
  const QuizScreen({super.key, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final SpeechService _speechService = SpeechService();
  final AudioPlayer _audioPlayer = AudioPlayer();

  String? _selected;
  bool _isListening = false;
  bool? _isCorrect;
  bool _hasChecked = false;

  @override
  void initState() {
    super.initState();
    _speechService.initSpeech();
    Future.microtask(
      () => context.read<QuizProvider>().loadLessons(widget.category),
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playSound(String url) async {
    if (url.isEmpty) return;
    await _audioPlayer.play(UrlSource(url));
  }

  void _toggleRecording() {
    if (_isListening) {
      _speechService.stopListening();
      setState(() => _isListening = false);
    } else {
      setState(() {
        _isListening = true;
        _selected = null;
      });
      _speechService.startListening((words) {
        setState(() {
          _selected = words;
          if (!_speechService.isListening) _isListening = false;
        });
      });
    }
  }

  void _validateAnswer() {
    final quiz = context.read<QuizProvider>();
    final q = quiz.questions[quiz.currentIndex];

    setState(() {
      _isCorrect =
          _selected?.trim().toLowerCase() ==
          q.correctAnswer.trim().toLowerCase();
      _hasChecked = true;
    });

    _showFeedbackSheet();
  }

  void _showFeedbackSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: _isCorrect! ? Colors.green : Colors.red,
                  child: Icon(
                    _isCorrect! ? Icons.check : Icons.close,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                Text(
                  _isCorrect! ? "Excellent! Great Job!" : "OOPS! Wrong Answer",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isCorrect! ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isCorrect! ? Colors.green : Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _proceedToNext();
                },
                child: const Text(
                  "CONTINUE",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _proceedToNext() async {
    final quiz = context.read<QuizProvider>();

    // Register answer in provider (increases score if correct)
    quiz.checkAnswer(_selected!);

    // If this was the last question
    if (quiz.currentIndex == quiz.questions.length - 1) {
      // 1. Save XP to Firestore
      await context.read<UserProvider>().addXP(quiz.score);

      // 2. Increment skill progress ring by 10% (0.1) in Firestore
      await context.read<UserProvider>().updateSkillProgress(widget.category);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            score: quiz.score,
            totalQuestions: quiz.questions.length,
          ),
        ),
      );
    } else {
      // MOVE TO NEXT QUESTION REGARDLESS OF CORRECTNESS
      setState(() {
        _selected = null;
        _isCorrect = null;
        _hasChecked = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizProvider>();
    if (quiz.isLoading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (quiz.questions.isEmpty)
      return const Scaffold(body: Center(child: Text("No questions found.")));

    final q = quiz.questions[quiz.currentIndex];
    final bool isSpeaking = q.type == "speaking";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: LinearProgressIndicator(
          value: (quiz.currentIndex + 1) / quiz.questions.length,
          color: const Color(0xFFFF8C42),
          backgroundColor: Colors.grey[200],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFFF8C42)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            Text(
              q.question,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            if (q.audioUrl != null) ...[
              GestureDetector(
                onTap: () => _playSound(q.audioUrl!),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: const Icon(
                    Icons.volume_up,
                    size: 40,
                    color: Color(0xFFFF8C42),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Tap below to hear the voice",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),
            ],

            if (isSpeaking) ...[
              const Spacer(),
              GestureDetector(
                onTap: _toggleRecording,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: _isListening
                      ? Colors.red
                      : const Color(0xFFFF8C42),
                  child: Icon(
                    _isListening ? Icons.stop : Icons.mic,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _selected ?? "Tap the mic to start recording",
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
              const Spacer(),
            ],

            if (!isSpeaking) ...[
              Expanded(
                child: ListView.builder(
                  itemCount: q.options?.length ?? 0,
                  itemBuilder: (context, index) {
                    final option = q.options![index];
                    final isThisSelected = _selected == option;
                    final bool isActuallyCorrect =
                        option.trim().toLowerCase() ==
                        q.correctAnswer.trim().toLowerCase();

                    // UI MISTAKE FIX: Logic for box borders to show correct answer learning
                    Color borderColor = Colors.grey[300]!;
                    if (_hasChecked) {
                      if (isActuallyCorrect)
                        borderColor = Colors.green; // Correct one turns Green
                      else if (isThisSelected && !_isCorrect!)
                        borderColor = Colors.red; // Wrong choice turns Red
                    } else if (isThisSelected) {
                      borderColor = const Color(0xFFFF8C42); // Selection color
                    }

                    return GestureDetector(
                      onTap: _hasChecked
                          ? null
                          : () => setState(() => _selected = option),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: borderColor, width: 2.5),
                          color:
                              isThisSelected ||
                                  (isActuallyCorrect && _hasChecked)
                              ? borderColor.withOpacity(0.05)
                              : Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(option, style: const TextStyle(fontSize: 18)),
                            if (_hasChecked && isActuallyCorrect)
                              const Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF8C42),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: (_selected == null || _hasChecked)
                    ? null
                    : _validateAnswer,
                child: const Text(
                  "Check",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
