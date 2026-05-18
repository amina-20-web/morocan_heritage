import "package:flutter/material.dart";

import "../../core/localization/app_localizations.dart";
import "../../widgets/glass_card.dart";

class RegionsScreen extends StatefulWidget {
  const RegionsScreen({super.key});

  @override
  State<RegionsScreen> createState() => _RegionsScreenState();
}

class _RegionsScreenState extends State<RegionsScreen> {
  String _selectedRegion = "Souss-Massa";

  static const Map<String, String> _details = {
    "Souss-Massa": "Traditions amazighes, huile d'argan et musique ahwach.",
    "Fes-Meknes": "Medina historique, zellige, artisanat et savoir-faire ancien.",
    "Marrakech-Safi": "Patrimoine vivant, festivals et arts populaires.",
    "Tanger-Tetouan-Al Hoceima": "Influences andalouses et artisanat du nord.",
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.t("interactive_map_title"),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: SizedBox(
            height: 220,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    l10n.t("interactive_map_hint"),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _details.keys
                      .map(
                        (region) => ChoiceChip(
                          label: Text(region),
                          selected: _selectedRegion == region,
                          onSelected: (_) {
                            setState(() => _selectedRegion = region);
                          },
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Text(
            "${l10n.t("region_details_prefix")}: ${_details[_selectedRegion]}",
          ),
        ),
      ],
    );
  }
}
