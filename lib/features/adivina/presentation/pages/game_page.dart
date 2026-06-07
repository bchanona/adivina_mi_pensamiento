import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Adivina tu Pensamiento',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<GameProvider>(
        builder: (context, game, _) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                _Header(theme: theme, game: game),
                const SizedBox(height: 24),
                _GuessCard(theme: theme, game: game),
                const SizedBox(height: 24),
                if (game.isPlaying) _ActionButtons(theme: theme, game: game),
                if (!game.isPlaying) _PlayAgainButton(theme: theme, game: game),
                const Spacer(),
                _HistoryWidget(theme: theme, game: game),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.theme, required this.game});

  final ThemeData theme;
  final GameProvider game;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _InfoChip(
              label: 'Intentos',
              value: '${game.attempts}/7',
              color: game.remainingAttempts <= 2
                  ? theme.colorScheme.error
                  : theme.colorScheme.primary,
            ),
            _InfoChip(
              label: 'Rango',
              value: '${game.low} - ${game.high}',
              color: theme.colorScheme.secondary,
            ),
          ],
        ),
        const SizedBox(height: 12),
        LinearProgressIndicator(
          value: game.attempts / 7,
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          color: game.remainingAttempts <= 2
              ? theme.colorScheme.error
              : theme.colorScheme.primary,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _GuessCard extends StatelessWidget {
  const _GuessCard({required this.theme, required this.game});

  final ThemeData theme;
  final GameProvider game;

  @override
  Widget build(BuildContext context) {
    final resultColor = switch (game.result) {
      GameResult.won => theme.colorScheme.primary,
      GameResult.lost => theme.colorScheme.error,
      GameResult.playing => theme.colorScheme.onSurface,
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            game.isPlaying ? '¿Tu número es...?' : 'Resultado',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              game.result == GameResult.won
                  ? '👍🏽'
                  : game.result == GameResult.lost
                      ? 'Fracasé'
                      : '${game.currentGuess}',
              key: ValueKey('${game.currentGuess}-${game.result}'),
              style: GoogleFonts.poppins(
                fontSize: 64,
                fontWeight: FontWeight.w800,
                color: resultColor,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            game.message,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: resultColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.theme, required this.game});

  final ThemeData theme;
  final GameProvider game;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: () => game.lower(),
            icon: const Icon(Icons.arrow_downward),
            label: Text(
              'Mi número es MENOR',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: () => game.correct(),
            icon: const Icon(Icons.check),
            label: Text(
              '¡CORRECTO!',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: () => game.higher(),
            icon: const Icon(Icons.arrow_upward),
            label: Text(
              'Mi número es MAYOR',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.tertiary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PlayAgainButton extends StatelessWidget {
  const _PlayAgainButton({required this.theme, required this.game});

  final ThemeData theme;
  final GameProvider game;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: () => game.startNewGame(),
        icon: const Icon(Icons.refresh),
        label: Text(
          'Jugar de nuevo',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _HistoryWidget extends StatelessWidget {
  const _HistoryWidget({required this.theme, required this.game});

  final ThemeData theme;
  final GameProvider game;

  @override
  Widget build(BuildContext context) {
    if (game.history.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Historial de intentos:',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: game.history.asMap().entries.map((entry) {
            final isLast = entry.key == game.history.length - 1;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isLast
                    ? theme.colorScheme.primaryContainer
                    : theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '#${entry.key + 1}  ${entry.value}',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: isLast ? FontWeight.w600 : FontWeight.w400,
                  color: isLast
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
