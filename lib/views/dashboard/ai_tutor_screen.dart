import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart'; // Add to pubspec.yaml
import '../../services/ai_service.dart';
import '../../services/speech_service.dart';

class AiTutorScreen extends StatefulWidget {
  const AiTutorScreen({super.key});

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen> {
  final TextEditingController _controller = TextEditingController();
  final AiService _aiService = AiService();
  final SpeechService _speechService = SpeechService();
  
  final List<Map<String, String>> _messages = [
    {"role": "ai", "content": "Annyeong! 🌟 I'm your tutor. You can speak or type to me!"}
  ];
  
  bool _isTyping = false;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _speechService.initSpeech();
  }

  void _send(String text) async {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add({"role": "user", "content": text});
      _isTyping = true;
      _controller.clear();
    });

    String response = await _aiService.getAiResponse(text, type: "chat");

    setState(() {
      _messages.add({"role": "ai", "content": response});
      _isTyping = false;
    });
  }

  void _toggleMic() {
    if (_isListening) {
      _speechService.stopListening();
      setState(() => _isListening = false);
    } else {
      setState(() => _isListening = true);
      _speechService.startListening((words) {
        if (!_speechService.isListening) {
          setState(() => _isListening = false);
          _send(words);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF8),
      appBar: AppBar(
        title: const Text("AI Tutor", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.orange), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (c, i) => _buildBubble(_messages[i]),
            ),
          ),
          if (_isTyping) const Padding(padding: EdgeInsets.all(8), child: Text("AI Tutor is thinking...", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic))),
          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildBubble(Map<String, String> m) {
    bool isAi = m['role'] == 'ai';
    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isAi ? Colors.white : Colors.orange,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
        ),
        // Renders the "Super Teacher" formatting (bold, lists) cleanly
        child: MarkdownBody(
          data: m['content']!,
          styleSheet: MarkdownStyleSheet(
            p: TextStyle(color: isAi ? Colors.black87 : Colors.white, height: 1.5),
            strong: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildInput() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Row(
        children: [
          IconButton(icon: Icon(_isListening ? Icons.stop : Icons.mic, color: _isListening ? Colors.red : Colors.grey), onPressed: _toggleMic),
          Expanded(child: TextField(controller: _controller, decoration: InputDecoration(hintText: _isListening ? "Listening..." : "Type something...", border: InputBorder.none))),
          IconButton(icon: const Icon(Icons.send, color: Colors.orange), onPressed: () => _send(_controller.text)),
        ],
      ),
    );
  }
}