import "package:flutter/material.dart";

import "../ai/chatbot_service.dart";
import "../core/localization/app_localizations.dart";

class ChatbotSheet extends StatefulWidget {
  final ChatbotService chatbotService;

  const ChatbotSheet({super.key, required this.chatbotService});

  @override
  State<ChatbotSheet> createState() => _ChatbotSheetState();
}

class _ChatbotSheetState extends State<ChatbotSheet> {
  final _controller = TextEditingController();
  final List<String> _messages = [];
  bool _loading = false;

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _loading) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _messages.add("${l10n.t("you_prefix")}: $text");
      _loading = true;
      _controller.clear();
    });
    String response;
    try {
      response = await widget.chatbotService.ask(text);
    } catch (_) {
      response = "Erreur reseau. Verifiez votre connexion et la cle API.";
    }
    if (!mounted) return;
    setState(() {
      _messages.add("${l10n.t("ai_prefix")}: $response");
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              l10n.t("chatbot_title"),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(_messages[i]),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: l10n.t("chatbot_hint"),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _send,
                  icon: _loading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
