import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/game_state.dart';
import '../widgets/themed_background.dart';
import 'learning_screen.dart';

class HomeScreen extends StatefulWidget {
  final GameState game;
  final VoidCallback onChanged;

  const HomeScreen({
    super.key,
    required this.game,
    required this.onChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker picker = ImagePicker();

  Future<void> changePhoto() async {
    try {
      final file = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 60,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (file == null || !mounted) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => widget.game.playerPhoto = bytes);
      widget.onChanged();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto player berhasil diperbarui!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memilih foto: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final foreground = theme.colorScheme.onSurface;
    final muted = theme.colorScheme.onSurfaceVariant;
    final panelColor = isDark ? const Color(0xCC081426) : Colors.white.withValues(alpha: .92);
    final panelBorder = isDark ? Colors.white12 : const Color(0xFFDCE4F1);

    final int xpTarget = game.expNeeded;
    final int currentXp = game.exp.clamp(0, xpTarget);
    final double xpProgress = xpTarget > 0
        ? (currentXp / xpTarget).clamp(0.0, 1.0)
        : 0.0;

    return Stack(
      fit: StackFit.expand,
      children: [
        const ThemedBackground(assetPath: 'assets/backgrounds/home_bg.png', darkOverlay: .38),
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    'CODING ADVENTURE',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: muted,
                      letterSpacing: 2.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: changePhoto,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: theme.colorScheme.primary, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: theme.colorScheme.primary.withValues(alpha: .22),
                                blurRadius: 22,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 58,
                            backgroundColor: theme.colorScheme.surfaceContainerHighest,
                            backgroundImage: game.playerPhoto != null
                                ? MemoryImage(game.playerPhoto!)
                                : null,
                            child: game.playerPhoto == null
                                ? Icon(Icons.person, size: 62, color: muted)
                                : null,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: changePhoto,
                        icon: const Icon(Icons.camera_alt_rounded, size: 17),
                        label: const Text('Ubah Foto Player'),
                      ),
                      Text(
                        game.playerName,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('PLAYER LEVEL ${game.level}', style: theme.textTheme.labelMedium?.copyWith(color: muted, letterSpacing: 1.4)),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(child: _StatCard(title: 'LEVEL', value: '${game.level}', icon: Icons.stars_rounded, isDark: isDark)),
                    const SizedBox(width: 10),
                    Expanded(child: _StatCard(title: 'COIN', value: '${game.coins}', icon: Icons.monetization_on_rounded, isDark: isDark)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _StatCard(title: 'BATTLE POINT', value: '${game.battlePoint}', icon: Icons.bolt_rounded, isDark: isDark)),
                    const SizedBox(width: 10),
                    Expanded(child: _StatCard(title: 'CODEMON', value: '${game.ownedCodemons.length}', icon: Icons.catching_pokemon_rounded, isDark: isDark)),
                  ],
                ),
                const SizedBox(height: 12),
                _ProgressPanel(
                  title: 'PLAYER XP',
                  value: '$currentXp/$xpTarget XP',
                  progress: xpProgress,
                  footer: '${(xpProgress * 100).toStringAsFixed(0)}% menuju Level ${game.level + 1}',
                  color: const Color(0xFFFFC857),
                  panelColor: panelColor,
                  borderColor: panelBorder,
                  foreground: foreground,
                  muted: muted,
                  icon: Icons.bolt_rounded,
                ),
                const SizedBox(height: 10),
                _ProgressPanel(
                  title: 'PLAYER HP',
                  value: '${game.hp}/${game.maxHp}',
                  progress: game.maxHp > 0 ? (game.hp / game.maxHp).clamp(0.0, 1.0) : 0,
                  color: const Color(0xFF43C98B),
                  panelColor: panelColor,
                  borderColor: panelBorder,
                  foreground: foreground,
                  muted: muted,
                  icon: Icons.favorite_rounded,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: panelColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: panelBorder),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.code_rounded, size: 38, color: theme.colorScheme.primary),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('CODING JOURNEY', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                          const SizedBox(height: 4),
                          Text(
                            game.javascriptUnlocked ? 'HTML • CSS • JavaScript' : game.cssUnlocked ? 'HTML • CSS' : 'HTML',
                            style: theme.textTheme.bodySmall?.copyWith(color: muted),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const Divider(height: 1),
                const SizedBox(height: 22),
                LearningSection(game: game),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isDark;

  const _StatCard({required this.title, required this.value, required this.icon, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xCC081426) : Colors.white.withValues(alpha: .94),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white12 : const Color(0xFFDCE4F1)),
      ),
      child: Column(children: [
        Icon(icon, size: 27, color: theme.colorScheme.primary),
        const SizedBox(height: 6),
        Text(value, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 2),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, letterSpacing: .7)),
      ]),
    );
  }
}

class _ProgressPanel extends StatelessWidget {
  final String title;
  final String value;
  final double progress;
  final String? footer;
  final Color color;
  final Color panelColor;
  final Color borderColor;
  final Color foreground;
  final Color muted;
  final IconData icon;

  const _ProgressPanel({required this.title, required this.value, required this.progress, this.footer, required this.color, required this.panelColor, required this.borderColor, required this.foreground, required this.muted, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(color: panelColor, borderRadius: BorderRadius.circular(19), border: Border.all(color: borderColor)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [Icon(icon, color: color, size: 19), const SizedBox(width: 7), Expanded(child: Text(title, style: TextStyle(color: foreground, fontWeight: FontWeight.w900, letterSpacing: .7))), Text(value, style: TextStyle(color: foreground, fontWeight: FontWeight.bold))]),
        const SizedBox(height: 10),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 10, backgroundColor: muted.withValues(alpha: .18), valueColor: AlwaysStoppedAnimation(color))),
        if (footer != null) ...[
          const SizedBox(height: 7),
          Align(alignment: Alignment.centerRight, child: Text(footer!, style: TextStyle(color: muted, fontSize: 11))),
        ],
      ]),
    );
  }
}
