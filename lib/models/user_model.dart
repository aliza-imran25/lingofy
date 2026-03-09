class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String? selectedLanguage;
  final String? level;
  final int dailyGoalLimit;
  final int totalXP;
  final int timeSpentToday;
  final int streak;
  // REAL PROGRESS FIELDS
  final double listeningProgress;
  final double speakingProgress;
  final double readingProgress;
  final double writingProgress;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    this.selectedLanguage,
    this.level,
    this.dailyGoalLimit = 15,
    this.totalXP = 0,
    this.timeSpentToday = 0,
    this.streak = 0,
    this.listeningProgress = 0.0,
    this.speakingProgress = 0.0,
    this.readingProgress = 0.0,
    this.writingProgress = 0.0,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      selectedLanguage: map['selectedLanguage'],
      level: map['level'],
      dailyGoalLimit: map['dailyGoalLimit'] ?? 15,
      totalXP: map['totalXP'] ?? 0,
      timeSpentToday: map['timeSpentToday'] ?? 0,
      streak: map['streak'] ?? 0,
      listeningProgress: (map['listeningProgress'] ?? 0.0).toDouble(),
      speakingProgress: (map['speakingProgress'] ?? 0.0).toDouble(),
      readingProgress: (map['readingProgress'] ?? 0.0).toDouble(),
      writingProgress: (map['writingProgress'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'selectedLanguage': selectedLanguage,
      'level': level,
      'dailyGoalLimit': dailyGoalLimit,
      'totalXP': totalXP,
      'timeSpentToday': timeSpentToday,
      'streak': streak,
      'listeningProgress': listeningProgress,
      'speakingProgress': speakingProgress,
      'readingProgress': readingProgress,
      'writingProgress': writingProgress,
    };
  }
}