import 'package:flutter/material.dart';

/// Background yang mengikuti tema aplikasi.
/// Dark mode memakai ilustrasi asli, sedangkan light mode memakai
/// gradient terang agar tidak menyisakan area gelap di tengah layar.
class ThemedBackground extends StatelessWidget {
  final String assetPath;
  final double darkOverlay;

  const ThemedBackground({
    super.key,
    required this.assetPath,
    this.darkOverlay = 0.24,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!isDark) {
      return Positioned.fill(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF8FAFF), Color(0xFFEAF0FA), Color(0xFFF3F6FC)],
            ),
          ),
        ),
      );
    }

    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            assetPath,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF071225), Color(0xFF101A35)],
                ),
              ),
            ),
          ),
          ColoredBox(color: Colors.black.withValues(alpha: darkOverlay)),
        ],
      ),
    );
  }
}
