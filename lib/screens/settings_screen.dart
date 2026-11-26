import 'package:flutter/material.dart';
import '../models/game_state.dart';

class SettingsScreen extends StatelessWidget {
  final GameState game;
  final ValueChanged<bool> onThemeChanged;
  final VoidCallback onChanged;
  const SettingsScreen({super.key, required this.game, required this.onThemeChanged, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text('PREFERENCES', style: TextStyle(color: Theme.of(context).colorScheme.primary, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('Pengaturan', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
      const SizedBox(height: 18),
      Card(child: Column(children: [
        SwitchListTile.adaptive(
          secondary: Icon(game.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
          title: const Text('Dark Mode'), subtitle: Text(game.isDarkMode ? 'Tampilan gelap aktif' : 'Tampilan terang aktif'),
          value: game.isDarkMode,
          onChanged: (value) { game.isDarkMode = value; onThemeChanged(value); onChanged(); },
        ),
        const Divider(height: 1),
        SwitchListTile.adaptive(
          secondary: const Icon(Icons.music_note_rounded), title: const Text('Background Music'),
          subtitle: const Text('Pengaturan musik lobby dan battle'), value: game.musicEnabled,
          onChanged: (value) { game.musicEnabled = value; onChanged(); },
        ),
        const Divider(height: 1),
        SwitchListTile.adaptive(
          secondary: const Icon(Icons.volume_up_rounded), title: const Text('Sound Effects'),
          subtitle: const Text('Efek suara tombol, battle, dan reward'), value: game.soundEnabled,
          onChanged: (value) { game.soundEnabled = value; onChanged(); },
        ),
      ])),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(16)), child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.info_outline_rounded), SizedBox(width: 12), Expanded(child: Text('Preferensi disimpan ke akun Codemon dan akan digunakan kembali saat kamu login. Pengaturan musik akan dihubungkan ke pemutar musik pada tahap audio berikutnya.')),
      ])),
    ]);
  }
}
