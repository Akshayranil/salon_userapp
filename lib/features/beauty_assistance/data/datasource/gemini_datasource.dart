
import 'package:firebase_ai/firebase_ai.dart';

class BeautyAiDataSource {
  late final GenerativeModel _model;
  late final ChatSession _chat;

  BeautyAiDataSource() {
    // Connect to Gemini Developer API through Firebase AI Logic.
    final ai = FirebaseAI.googleAI();

    // Select the Gemini model.
    _model = ai.generativeModel(
      model: 'gemini-3.5-flash-lite',
    );

    // Start a conversation.
    _chat = _model.startChat();
  }

  // Send a message and receive Gemini's response.
  Future<String> sendMessage(String message) async {
    final response = await _chat.sendMessage(
      Content.text(message),
    );

    return response.text ?? 'Sorry, I could not generate a response.';
  }
}
