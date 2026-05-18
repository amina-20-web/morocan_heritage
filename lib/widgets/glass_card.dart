import "package:flutter/material.dart";

import "../core/theme/app_theme.dart";

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const GlassCard({super.key, required this.child, this.padding, this.onTap});

  @override
  Widget build(BuildContext context) {
    final content = AppTheme.glassContainer(
      padding: padding ?? const EdgeInsets.all(16),
      child: child,
    );
    if (onTap == null) {
      return content;
    }
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(24), child: content);
  }
}
