import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lesson_model.dart';

class QuizProvider with ChangeNotifier {
  List<LessonModel> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = false;

  List<LessonModel> get questions => _questions;
  int get currentIndex => _currentIndex;
  int get score => _score;
  bool get isLoading => _isLoading;

  /// Resets the quiz state before starting a new session
  void reset() {
    _questions = [];
    _currentIndex = 0;
    _score = 0;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadLessons(String category) async {
    _isLoading = true;
    _questions = [];
    _currentIndex = 0;
    _score = 0;
    notifyListeners();

    try {
      final snap = await FirebaseFirestore.instance
          .collection('lessons')
          .where('category', isEqualTo: category.toLowerCase())
          .limit(10)
          .get();

      _questions = snap.docs
          .map((d) => LessonModel.fromMap(d.data(), d.id))
          .toList();
    } catch (e) {
      debugPrint("Error loading lessons: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadQuickQuiz() async {
    _isLoading = true;
    _questions = [];
    _currentIndex = 0;
    _score = 0;
    notifyListeners();

    try {
      final snap = await FirebaseFirestore.instance.collection('lessons').get();

      List<LessonModel> allQuestions = snap.docs
          .map((d) => LessonModel.fromMap(d.data(), d.id))
          .toList();

      allQuestions.shuffle();
      _questions = allQuestions.take(10).toList();
    } catch (e) {
      debugPrint("Quick Quiz Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  void checkAnswer(String ans) {
    if (_questions.isEmpty) return; // Safety check

    if (ans.trim().toLowerCase() ==
        _questions[_currentIndex].correctAnswer.trim().toLowerCase()) {
      _score += 10;
    }
    
    // UI logic handles the navigation; provider just updates current index
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
    }
    notifyListeners();
  }
}