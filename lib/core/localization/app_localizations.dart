import "package:flutter/widgets.dart";
import "package:provider/provider.dart";

import "../services/app_state.dart";

class AppLocalizations {
  final String language;

  const AppLocalizations(this.language);

  static const Map<String, Map<String, String>> _strings = {
    "FR": {
      "chatbot": "Chatbot",
      "chatbot_title": "Chatbot Culturel",
      "chatbot_hint": "Posez une question culturelle...",
      "you_prefix": "Vous",
      "ai_prefix": "Guide IA",
      "home_title": "Explorez l'âme du Maroc",
      "home_subtitle":
          "Voyagez entre regions, arts, traditions et evenements culturels.",
      "discover": "Decouvrir",
      "popular_regions": "Regions populaires",
      "interactive_map_title": "Carte interactive du Maroc",
      "interactive_map_hint":
          "Choisissez une region pour afficher ses details culturels.",
      "cultural_calendar": "Calendrier culturel",
      "profile_title": "Profil Culturel",
      "profile_subtitle": "Favoris, historique et preferences",
      "dark_theme": "Theme sombre",
      "language": "Langue",
      "synced_favorites": "Favoris synchronises",
      "history": "Historique",
      "guest_mode": "Mode invite",
      "logout": "Deconnexion",
      "discover_hint": "Ouverture de la section Regions",
      "details_soon": "Details a venir",
      "region_details_prefix": "Details culturels",
      "auth_title": "Connexion culturelle",
      "email": "Email",
      "password": "Mot de passe",
      "login": "Connexion",
      "register": "Inscription",
      "guest_mode_cta": "Mode invite",
      "google_soon": "Google Sign-In bientot disponible",
      "auth_success_login": "Connexion reussie",
      "auth_success_register": "Inscription reussie",
      "auth_error": "Erreur d'authentification",
    },
    "EN": {
      "chatbot": "Chatbot",
      "chatbot_title": "Cultural Chatbot",
      "chatbot_hint": "Ask a cultural question...",
      "you_prefix": "You",
      "ai_prefix": "AI Guide",
      "home_title": "Explore Morocco's soul",
      "home_subtitle":
          "Travel through regions, arts, traditions, and cultural events.",
      "discover": "Discover",
      "popular_regions": "Popular Regions",
      "interactive_map_title": "Interactive map of Morocco",
      "interactive_map_hint":
          "Pick a region to display its cultural highlights.",
      "cultural_calendar": "Cultural calendar",
      "profile_title": "Cultural Profile",
      "profile_subtitle": "Favorites, history, and preferences",
      "dark_theme": "Dark theme",
      "language": "Language",
      "synced_favorites": "Synced favorites",
      "history": "History",
      "guest_mode": "Guest mode",
      "logout": "Logout",
      "discover_hint": "Opening Regions section",
      "details_soon": "Details coming soon",
      "region_details_prefix": "Cultural details",
      "auth_title": "Cultural Sign-In",
      "email": "Email",
      "password": "Password",
      "login": "Login",
      "register": "Register",
      "guest_mode_cta": "Guest mode",
      "google_soon": "Google Sign-In coming soon",
      "auth_success_login": "Login successful",
      "auth_success_register": "Registration successful",
      "auth_error": "Authentication error",
    },
    "AR": {
      "chatbot": "روبوت المحادثة",
      "chatbot_title": "مساعد ثقافي",
      "chatbot_hint": "اطرح سؤالا ثقافيا...",
      "you_prefix": "أنت",
      "ai_prefix": "الدليل الذكي",
      "home_title": "اكتشف روح المغرب",
      "home_subtitle":
          "سافر عبر الجهات والفنون والتقاليد والفعاليات الثقافية.",
      "discover": "اكتشف",
      "popular_regions": "الجهات الاكثر شهرة",
      "interactive_map_title": "خريطة المغرب التفاعلية",
      "interactive_map_hint": "اختر جهة لعرض التفاصيل الثقافية.",
      "cultural_calendar": "الرزنامة الثقافية",
      "profile_title": "الملف الثقافي",
      "profile_subtitle": "المفضلة والسجل والتفضيلات",
      "dark_theme": "الوضع الداكن",
      "language": "اللغة",
      "synced_favorites": "مفضلة متزامنة",
      "history": "السجل",
      "guest_mode": "وضع الضيف",
      "logout": "تسجيل الخروج",
      "discover_hint": "فتح قسم الجهات",
      "details_soon": "التفاصيل قريبا",
      "region_details_prefix": "تفاصيل ثقافية",
      "auth_title": "تسجيل الدخول الثقافي",
      "email": "البريد الإلكتروني",
      "password": "كلمة المرور",
      "login": "دخول",
      "register": "تسجيل",
      "guest_mode_cta": "وضع الضيف",
      "google_soon": "تسجيل Google متاح قريبا",
      "auth_success_login": "تم تسجيل الدخول بنجاح",
      "auth_success_register": "تم إنشاء الحساب بنجاح",
      "auth_error": "خطأ في المصادقة",
    },
  };

  static AppLocalizations of(BuildContext context) {
    final language = context.select<AppState, String>((state) => state.language);
    return AppLocalizations(language);
  }

  String t(String key) {
    final selected = _strings[language];
    final fallback = _strings["FR"]!;
    return selected?[key] ?? fallback[key] ?? key;
  }
}
