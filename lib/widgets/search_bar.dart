import "package:flutter/material.dart";

import "glass_card.dart";

class CulturalSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const CulturalSearchBar({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: TextField(
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "Rechercher régions, arts, événements...",
          hintStyle: TextStyle(color: Colors.white70),
          prefixIcon: Icon(Icons.search, color: Colors.white70),
        ),
      ),
    );
  }
}
