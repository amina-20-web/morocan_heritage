import "dart:convert";

import "package:http/http.dart" as http;

import "../core/constants/app_constants.dart";

class GeminiService {
  static const String _baseUrl =
      "https://generativelanguage.googleapis.com/v1beta/models";

  Map<String, String> get _headers => {"Content-Type": "application/json"};

  Future<String> generateText(String prompt) async {
    if (AppConstants.geminiApiKey.isEmpty) {
      return "API key Gemini manquante. Ajoute --dart-define=GEMINI_API_KEY=...";
    }

    final uri = Uri.parse(
      "$_baseUrl/${AppConstants.geminiModel}:generateContent?key=${AppConstants.geminiApiKey}",
    );

    late final http.Response response;
    try {
      response = await http
          .post(
            uri,
            headers: _headers,
            body: jsonEncode({
              "contents": [
                {
                  "parts": [
                    {"text": prompt},
                  ],
                },
              ],
            }),
          )
          .timeout(const Duration(seconds: 20));
    } catch (_) {
      return "Erreur reseau Gemini. Reessaie dans quelques instants.";
    }

    if (response.statusCode >= 400) {
      return "Erreur Gemini (${response.statusCode}). Verifie la cle API et le quota.";
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
        "Aucune reponse.";
  }

  Future<String> describeArtworkFromImage(String base64Image) {
    const systemPrompt =
        "Analyse cet objet artistique marocain et retourne: origine, histoire, region et signification culturelle.";
    return generateText("$systemPrompt\nImage(Base64): $base64Image");
  }
}
