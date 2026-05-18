import "package:flutter/material.dart";

import "../../core/localization/app_localizations.dart";
import "../../widgets/glass_card.dart";

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.t("cultural_calendar"),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: ListTile(
            title: const Text("Festival Gnaoua"),
            subtitle: const Text("Essaouira - Juin 2026"),
            leading: const Icon(Icons.event_available, color: Colors.greenAccent),
            trailing: IconButton(
              icon: const Icon(Icons.notifications_active_outlined),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.t("details_soon"))),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        GlassCard(
          child: ListTile(
            title: const Text("Exposition d'art contemporain"),
            subtitle: const Text("Rabat - Septembre 2026"),
            leading: const Icon(Icons.museum, color: Colors.orangeAccent),
            trailing: IconButton(
              icon: const Icon(Icons.notifications_active_outlined),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.t("details_soon"))),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
