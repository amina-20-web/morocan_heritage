import "package:flutter/material.dart";
import "package:provider/provider.dart";

import "../../core/constants/app_constants.dart";
import "../../core/localization/app_localizations.dart";
import "../../core/services/app_state.dart";
import "../../widgets/glass_card.dart";

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GlassCard(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(l10n.t("profile_title")),
            subtitle: Text(l10n.t("profile_subtitle")),
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            children: [
              SwitchListTile(
                value: state.darkTheme,
                onChanged: (_) => state.toggleTheme(),
                title: Text(l10n.t("dark_theme")),
              ),
              ListTile(
                title: Text(l10n.t("language")),
                trailing: DropdownButton<String>(
                  value: state.language,
                  dropdownColor: Theme.of(context).colorScheme.surface,
                  items: AppConstants.supportedLanguages
                      .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) state.setLanguage(value);
                  },
                ),
              ),
              ListTile(title: Text(l10n.t("synced_favorites"))),
              ListTile(title: Text(l10n.t("history"))),
              ListTile(
                title: Text(l10n.t("guest_mode")),
                trailing: Switch(
                  value: state.isGuest,
                  onChanged: state.setGuestMode,
                ),
              ),
              ListTile(
                title: Text(l10n.t("logout")),
                trailing: const Icon(Icons.logout),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
