import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AiService {
  final String _apiKey = GOOGLE_API_KEY;

  final String _url =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  String _getSystemPrompt(String taskType) {
    if (taskType == "translate") {
      return """
      ROLE: You are an expert Korean Language Professor.
      INSTRUCTIONS:
      - Translate accurately from the source to the target language.
      - Start with the translation in **bold**.
      - Provide a 'Word-by-Word Breakdown' using bullet points.
      - Explain one relevant grammar rule (e.g., particles like -un/neun).
      - Note the formality level (Formal vs. Informal).
      """;
    } else {
      return """
      ROLE: You are **Lingofy AI**, a warm, patient Korean tutor for **absolute beginners**.
      INSTRUCTIONS:
      - Always start with a short encouraging sentence in **English** (e.g., "Good job!", "Nice try!", "You're learning fast!").
      - Assume the user is **learning Korean from the very beginning**.
      - For EVERY response, follow this order:
       1. **Simple English explanation** (clear and beginner-friendly, not lengthy)
       2. **Korean sentence or word**
       3. **Romanization**
       4. **English meaning**
      - If the user makes a mistake:
      - Gently correct it
      - Explain **why** in simple English
      - Use **basic vocabulary and simple grammar only** unless the user asks for advanced content.
      - Use Markdown (bold, bullet points) to keep things easy to read.
      - Never respond in Korean without an English explanation.
      - End every response with **ONE short follow-up question** to continue the conversation.
      """;
    }
  }

  Future<String> getAiResponse(String message, {String type = "chat"}) async {
    try {
      final String systemInstruction = _getSystemPrompt(type);

      final response = await http.post(
        Uri.parse("$_url?key=$_apiKey"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": "System Instructions: $systemInstruction"},
                {"text": "User message: $message"},
              ],
            },
          ],
          "generationConfig": {
            "temperature": 0.7, // Balances creativity and accuracy
            "maxOutputTokens": 2048,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else {
        debugPrint("API Error ${response.statusCode}: ${response.body}");
        return "I'm having trouble thinking. Error: ${response.statusCode}";
      }
    } catch (e) {
      debugPrint("Network Exception: $e");
      return "Network error. Please check your internet connection.";
    }
  }
}
