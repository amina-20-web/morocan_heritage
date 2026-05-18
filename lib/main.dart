import "package:curved_navigation_bar/curved_navigation_bar.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";

import "ai/chatbot_service.dart";
import "ai/gemini_service.dart";
import "core/constants/app_constants.dart";
import "core/localization/app_localizations.dart";
import "core/services/app_state.dart";
import "core/theme/app_theme.dart";
import "screens/arts/arts_screen.dart";
import "screens/events/events_screen.dart";
import "screens/home/home_screen.dart";
import "screens/profile/profile_screen.dart";
import "screens/regions/regions_screen.dart";
import "widgets/chatbot_sheet.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Permet de lancer l'UI même sans configuration Firebase locale.
  }
  runApp(const CulturalMoroccoApp());
}

class CulturalMoroccoApp extends StatelessWidget {
  const CulturalMoroccoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (context, state, _) => MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: state.darkTheme ? ThemeMode.dark : ThemeMode.light,
          home: const MainShell(),
        ),
      ),
    );
  }
}

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final l10n = AppLocalizations.of(context);
    const pages = [
      HomeScreen(),
      RegionsScreen(),
      ArtsScreen(),
      EventsScreen(),
      ProfileScreen(),
    ];

    return Container(
      decoration: AppTheme.gradientBackground(state.darkTheme),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          child: KeyedSubtree(
            key: ValueKey(state.tabIndex),
            child: pages[state.tabIndex],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: Colors.orangeAccent,
          foregroundColor: Colors.black,
          onPressed: () {
            final service = ChatbotService(GeminiService());
            showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.black87,
              builder: (_) => FractionallySizedBox(
                heightFactor: 0.86,
                child: ChatbotSheet(chatbotService: service),
              ),
            );
          },
          icon: const Icon(Icons.smart_toy_outlined),
          label: Text(l10n.t("chatbot")),
        ),
        bottomNavigationBar: CurvedNavigationBar(
          index: state.tabIndex,
          backgroundColor: Colors.transparent,
          color: const Color(0xCC111315),
          buttonBackgroundColor: Colors.orangeAccent,
          animationDuration: const Duration(milliseconds: 320),
          items: const [
            Icon(Icons.home_outlined, color: Colors.white),
            Icon(Icons.map_outlined, color: Colors.white),
            Icon(Icons.palette_outlined, color: Colors.white),
            Icon(Icons.event_outlined, color: Colors.white),
            Icon(Icons.person_outline, color: Colors.white),
          ],
          onTap: state.setTab,
        ),
      ),
    );
  }
}
