import "package:flutter/material.dart";

import "../../core/localization/app_localizations.dart";
import "../../widgets/glass_card.dart";

class ArtsScreen extends StatelessWidget {
  const ArtsScreen({super.key});

  static const categories = [
    "Zellige",
    "Poterie",
    "Musique",
    "Calligraphie",
    "Tapis",
    "Bijoux amazighs",
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = categories[index];
        return GlassCard(
          child: ListTile(
            leading: const Icon(Icons.palette_outlined, color: Colors.orangeAccent),
            title: Text(item),
            subtitle: const Text("Explorer les œuvres, symboles et traditions associées."),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${l10n.t("details_soon")}: $item")),
              );
            },
          ),
        );
      },
    );
  }
}
