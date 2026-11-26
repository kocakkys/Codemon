import 'package:flutter/material.dart';
import '../models/game_state.dart';

class LearningSection extends StatelessWidget {
  final GameState game;
  const LearningSection({super.key, required this.game});

  static const _languages = ['HTML', 'CSS', 'JavaScript'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('LEARNING CENTER', style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary, letterSpacing: 2, fontWeight: FontWeight.bold,
        )),
        const SizedBox(height: 8),
        Text('Peta Kemampuan', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        Text('Kemampuanmu dianalisis dari jawaban selama pertarungan.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 18),
        _summaryCard(context),
        const SizedBox(height: 18),
        ..._languages.map((language) => _languageCard(context, language)),
        const SizedBox(height: 18),
        _recommendationCard(context),
        const SizedBox(height: 22),
        Text('ACHIEVEMENTS', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.3)),
        const SizedBox(height: 12),
        _achievementGrid(context),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _summaryCard(BuildContext context) {
    final accuracy = game.totalAnswered == 0 ? 0 : (game.totalCorrectAnswers / game.totalAnswered * 100).round();
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(colors: [Color(0xFF173B65), Color(0xFF34266A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('OVERALL ACCURACY', style: TextStyle(color: Colors.white70, letterSpacing: 1.2, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('$accuracy%', style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w900)),
          const Spacer(),
          _miniStat('BENAR', '${game.totalCorrectAnswers}', Colors.greenAccent),
          const SizedBox(width: 18),
          _miniStat('SALAH', '${game.totalIncorrectAnswers}', Colors.orangeAccent),
        ]),
        const SizedBox(height: 12),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(
          value: game.totalAnswered == 0 ? 0 : game.totalCorrectAnswers / game.totalAnswered,
          minHeight: 9, backgroundColor: Colors.white24,
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF69E0C2)),
        )),
        const SizedBox(height: 7),
        Text('${game.totalAnswered} soal telah dijawab', style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    );
  }

  Widget _miniStat(String label, String value, Color color) => Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
    Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1)),
  ]);

  Widget _languageCard(BuildContext context, String language) {
    final stats = game.learningStats[language] ?? const {'correct': 0, 'incorrect': 0};
    final correct = stats['correct'] ?? 0;
    final incorrect = stats['incorrect'] ?? 0;
    final total = correct + incorrect;
    final rate = game.accuracyFor(language);
    final color = language == 'HTML' ? const Color(0xFFFF8A65) : language == 'CSS' ? const Color(0xFF64B5F6) : const Color(0xFFFFD54F);
    return Container(
      margin: const EdgeInsets.only(bottom: 11), padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withValues(alpha: .35))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Container(width: 10, height: 34, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))), const SizedBox(width: 11), Expanded(child: Text(language, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))), Text('$correct / $total', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600))]),
        const SizedBox(height: 12),
        ClipRRect(borderRadius: BorderRadius.circular(12), child: LinearProgressIndicator(value: total == 0 ? 0 : rate, minHeight: 9, backgroundColor: Theme.of(context).dividerColor, valueColor: AlwaysStoppedAnimation(color))),
        const SizedBox(height: 7),
        Text(total == 0 ? 'Belum ada data pertarungan' : 'Akurasi ${(rate * 100).round()}% • $incorrect jawaban perlu diperbaiki', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
      ]),
    );
  }

  Widget _recommendationCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: .55), borderRadius: BorderRadius.circular(20)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.auto_awesome_rounded, color: Theme.of(context).colorScheme.primary, size: 28),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('REKOMENDASI BELAJAR', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .8)),
          const SizedBox(height: 7), Text(game.learningRecommendation),
          if (game.totalAnswered > 0) ...[
            const SizedBox(height: 8), Text('Prioritas latihan: ${game.recommendedLanguage}', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ])),
      ]),
    );
  }

  Widget _achievementGrid(BuildContext context) {
    const all = <_Achievement>[
      _Achievement('first_correct', 'Langkah Pertama', 'Jawab 1 soal dengan benar', Icons.flag_rounded),
      _Achievement('quick_learner', 'Quick Learner', 'Kumpulkan 10 jawaban benar', Icons.bolt_rounded),
      _Achievement('coding_master', 'Coding Master', 'Kumpulkan 50 jawaban benar', Icons.workspace_premium_rounded),
      _Achievement('first_win', 'First Victory', 'Menangkan pertarungan pertama', Icons.shield_rounded),
      _Achievement('codemon_collector', 'Collector', 'Miliki 3 Codemon', Icons.catching_pokemon_rounded),
      _Achievement('level_five', 'Rising Star', 'Capai level 5', Icons.star_rounded),
    ];
    final unlocked = game.unlockedAchievements.toSet();
    return GridView.builder(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      itemCount: all.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.35),
      itemBuilder: (context, index) {
        final item = all[index]; final active = unlocked.contains(item.id);
        return Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(17), border: Border.all(color: active ? const Color(0xFFFFC857) : Theme.of(context).dividerColor)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(item.icon, color: active ? const Color(0xFFFFC857) : Theme.of(context).disabledColor, size: 25), const SizedBox(height: 7),
          Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 3), Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4), Text(active ? 'UNLOCKED' : 'LOCKED', style: TextStyle(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.w900, color: active ? const Color(0xFFFFC857) : Theme.of(context).disabledColor)),
        ]));
      },
    );
  }
}

class _Achievement {
  final String id, title, description;
  final IconData icon;
  const _Achievement(this.id, this.title, this.description, this.icon);
}
