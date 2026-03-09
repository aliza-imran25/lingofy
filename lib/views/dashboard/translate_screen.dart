import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../services/ai_service.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  final TextEditingController _inputController = TextEditingController();
  final AiService _aiService = AiService();
  String _translatedText = '';
  bool _isLoading = false;
  String _selectedFrom = 'English';
  String _selectedTo = 'Korean';

  final List<String> languages = ['English', 'Korean', 'Spanish', 'French', 'German'];

  Future<void> _translateText() async {
    if (_inputController.text.trim().isEmpty) return;
    setState(() => _isLoading = true);

    try {
      final prompt = "Translate from $_selectedFrom to $_selectedTo: ${_inputController.text}";
      final response = await _aiService.getAiResponse(prompt, type: "translate");
      setState(() => _translatedText = response.trim());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Translate", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)), backgroundColor: Colors.white, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildLanguagePicker(),
            const SizedBox(height: 25),
            TextField(controller: _inputController, maxLines: 4, decoration: InputDecoration(hintText: "Enter text...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
            const SizedBox(height: 20),
            _buildTranslateBtn(),
            if (_translatedText.isNotEmpty || _isLoading) _buildOutput(),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguagePicker() {
    return Row(
      children: [
        _drop(_selectedFrom, (v) => setState(() => _selectedFrom = v!)),
        const Icon(Icons.arrow_forward, color: Colors.grey),
        _drop(_selectedTo, (v) => setState(() => _selectedTo = v!)),
      ],
    );
  }

  Widget _drop(String value, ValueChanged<String?> onCh) {
    return Expanded(child: DropdownButton<String>(value: value, isExpanded: true, items: languages.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(), onChanged: onCh));
  }

  Widget _buildTranslateBtn() {
    return SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), onPressed: _isLoading ? null : _translateText, child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("TRANSLATE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))));
  }

  Widget _buildOutput() {
    return Container(
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.orange.withOpacity(0.05), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.orange.withOpacity(0.2))),
      child: _isLoading ? const Center(child: Text("Professor is translating...")) : MarkdownBody(data: _translatedText),
    );
  }
}