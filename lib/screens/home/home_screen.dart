import "package:flutter/material.dart";
import "package:provider/provider.dart";

import "../../core/localization/app_localizations.dart";
import "../../core/services/app_state.dart";
import "../../widgets/featured_card.dart";
import "../../widgets/region_card.dart";
import "../../widgets/search_bar.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 120), () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: AnimatedOpacity(
        opacity: _visible ? 1 : 0,
        duration: const Duration(milliseconds: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.t("home_title"),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.t("home_subtitle"),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            const CulturalSearchBar(),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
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
            const SizedBox(height: 18),
            const FeaturedCard(),
            const SizedBox(height: 20),
            Text(
              l10n.t("popular_regions"),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            const RegionCard(
              title: "Souss-Massa",
              description: "Terre amazighe, artisanat arganier et musiques ahwach.",
            ),
            const SizedBox(height: 10),
            const RegionCard(
              title: "Fes-Meknes",
              description: "Medinas imperiales, zellige, calligraphie et savoir-faire ancestral.",
            ),
            const SizedBox(height: 10),
            const RegionCard(
              title: "Marrakech-Safi",
              description: "Couleurs vibrantes, tapis, places culturelles et festivals.",
            ),
          ],
        ),
      ),
    );
  }
}
