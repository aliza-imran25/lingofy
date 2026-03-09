class LessonModel {
  final String id;
  final String category;
  final String
  type; // e.g., 'multiple_choice', 'listening', 'speaking', 'writing', 'grammar'
  final String question;
  final List<String>? options; // Used for Multiple Choice and Grammar Blocks
  final String correctAnswer;
  final String? audioUrl; // Used for Listening/Speaking types
  final String? imageUrl;
  final String? translation;

  LessonModel({
    required this.id,
    required this.category,
    required this.type,
    required this.question,
    this.options,
    required this.correctAnswer,
    this.audioUrl,
    this.imageUrl,
    this.translation,
  });

  // Updated factory to handle new fields from Firestore safely
  factory LessonModel.fromMap(Map<String, dynamic> map, String id) {
    return LessonModel(
      id: id,
      category: map['category'] ?? '',
      type: map['type'] ?? 'multiple_choice',
      question: map['question'] ?? '',
      // Ensures options are handled correctly if they exist
      options: map['options'] != null
          ? List<String>.from(map['options'])
          : null,
      correctAnswer: map['correctAnswer'] ?? '',
      audioUrl: map['audioUrl'],
      imageUrl: map['imageUrl'],
      translation: map['translation'],
    );
  }

  // Helper method to convert the model back to a map for Firestore uploads
  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'type': type,
      'question': question,
      'options': options,
      'correctAnswer': correctAnswer,
      'audioUrl': audioUrl,
      'imageUrl': imageUrl,
      'translation': translation,
    };
  }
}
