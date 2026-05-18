import "package:flutter/material.dart";

import "glass_card.dart";

class RegionCard extends StatefulWidget {
  final String title;
  final String description;

  const RegionCard({super.key, required this.title, required this.description});

  @override
  State<RegionCard> createState() => _RegionCardState();
}

class _RegionCardState extends State<RegionCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        scale: _hovered ? 1.03 : 1.0,
        child: GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(widget.description),
            ],
          ),
        ),
      ),
    );
  }
}
