import 'package:speech_to_text/speech_to_text.dart';

class SpeechService {
  final SpeechToText _speech = SpeechToText();

  Future<bool> initSpeech() async {
    return await _speech.initialize();
  }

  // Starts listening and returns the words as a string
  void startListening(Function(String) onResult) async {
    await _speech.listen(
      onResult: (result) => onResult(result.recognizedWords),
    );
  }

  void stopListening() async {
    await _speech.stop();
  }

  bool get isListening => _speech.isListening;
}