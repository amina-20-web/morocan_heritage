import "gemini_service.dart";

class ChatbotService {
  final GeminiService _geminiService;

  ChatbotService(this._geminiService);

  static const String systemPrompt = """
Tu es un guide culturel marocain expert spécialisé dans :
- patrimoine marocain
- architecture
- musique traditionnelle
- artisanat
- festivals
- histoire culturelle

Tu réponds de manière moderne, concise et éducative.
""";

  Future<String> ask(String question) {
    return _geminiService.generateText("$systemPrompt\nQuestion: $question");
  }
}
