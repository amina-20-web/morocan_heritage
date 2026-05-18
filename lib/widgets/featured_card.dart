import "package:flutter/material.dart";
import "package:provider/provider.dart";

import "../core/localization/app_localizations.dart";
import "../core/services/app_state.dart";
import "glass_card.dart";

class FeaturedCard extends StatelessWidget {
  const FeaturedCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Hero(
      tag: "featured-place",
      child: GlassCard(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: Container(
                height: 180,
                width: double.infinity,
                color: Colors.white10,
                alignment: Alignment.center,
                child: const Icon(Icons.photo, color: Colors.white70, size: 56),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lieu à la une", style: TextStyle(color: Colors.orangeAccent)),
                  SizedBox(height: 8),
                  Text("Médina de Fès", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text("Un patrimoine vivant entre artisanat, histoire et architecture."),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ElevatedButton(
                onPressed: () {
                  context.read<AppState>().setTab(1);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.t("discover_hint"))),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.black,
                ),
                child: Text(l10n.t("discover")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
