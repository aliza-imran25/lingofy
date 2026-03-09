import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  UserModel? get user => _user;

  // Listens to Firestore for real-time changes to the user's document
  void startListeningToUser() {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      _db.collection('users').doc(uid).snapshots().listen((snapshot) {
        if (snapshot.exists && snapshot.data() != null) {
          _user = UserModel.fromMap(snapshot.data()!);
          notifyListeners();
        }
      });
    }
  }

  // Increments skill progress by 10% (0.1) and caps at 100% (1.0)
  Future<void> updateSkillProgress(String category) async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _user == null) return;

    String fieldName;
    switch (category.toLowerCase()) {
      case 'listening': fieldName = 'listeningProgress'; break;
      case 'speaking': fieldName = 'speakingProgress'; break;
      case 'reading': fieldName = 'readingProgress'; break;
      case 'writing': fieldName = 'writingProgress'; break;
      default: return;
    }

    try {
      await _db.collection('users').doc(uid).update({
        fieldName: FieldValue.increment(0.1),
      });

      // Clamp value at 1.0 to prevent progress bar overflow
      final updatedDoc = await _db.collection('users').doc(uid).get();
      double currentVal = (updatedDoc.data()?[fieldName] ?? 0.0).toDouble();
      if (currentVal > 1.0) {
        await _db.collection('users').doc(uid).update({fieldName: 1.0});
      }
    } catch (e) {
      debugPrint("Progress update failed: $e");
    }
  }

  Future<void> addXP(int amount) async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      await _db.collection('users').doc(uid).update({
        'totalXP': FieldValue.increment(amount),
      });
    }
  }

  Future<void> updateWizardData(String lang, String level, int goal) async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      await _db.collection('users').doc(uid).update({
        'selectedLanguage': lang,
        'level': level,
        'dailyGoalLimit': goal,
      });
    }
  }

  //  Method to clear state on logout
  void clearUserData() {
    _user = null;
    notifyListeners();
  }
}