import "package:flutter/material.dart";
import "package:provider/provider.dart";

import "../../core/localization/app_localizations.dart";
import "../../core/services/app_state.dart";
import "../../firebase/auth_service.dart";
import "../../widgets/glass_card.dart";

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loading = true);
    try {
      await _authService.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      context.read<AppState>().setGuestMode(false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.t("auth_success_login"))),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${l10n.t("auth_error")}: $e")),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _register(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loading = true);
    try {
      await _authService.register(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      context.read<AppState>().setGuestMode(false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.t("auth_success_register"))),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${l10n.t("auth_error")}: $e")),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GlassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.t("auth_title"),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(labelText: l10n.t("email")),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(labelText: l10n.t("password")),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ElevatedButton(
                        onPressed: _loading ? null : () => _login(context),
                        child: Text(l10n.t("login")),
                      ),
                      ElevatedButton(
                        onPressed: _loading ? null : () => _register(context),
                        child: Text(l10n.t("register")),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.t("google_soon"))),
                          );
                        },
                        icon: const Icon(Icons.g_mobiledata),
                        label: const Text("Google Sign-In"),
                      ),
                      OutlinedButton(
                        onPressed: () => context.read<AppState>().setGuestMode(true),
                        child: Text(l10n.t("guest_mode_cta")),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
