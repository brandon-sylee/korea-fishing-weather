import 'package:flutter/material.dart';
import '../models/fishing_weather.dart';

class VerdictBanner extends StatelessWidget {
  final VerdictResult verdict;

  const VerdictBanner({super.key, required this.verdict});

  @override
  Widget build(BuildContext context) {
    final palette = _paletteFor(verdict.level);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [palette.start, palette.end],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: palette.shadow,
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0x33FFFFFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(palette.icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  verdict.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            verdict.subtitle,
            style: const TextStyle(
              color: Color(0xEEFFFFFF),
              fontSize: 15,
              height: 1.4,
            ),
          ),
          if (verdict.reasons.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: verdict.reasons
                  .map(
                    (reason) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x33FFFFFF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        reason,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  _VerdictPalette _paletteFor(VerdictLevel level) {
    switch (level) {
      case VerdictLevel.go:
        return const _VerdictPalette(
          start: Color(0xFF0E8F6B),
          end: Color(0xFF0B6F72),
          shadow: Color(0x330E8F6B),
          icon: Icons.check_circle_rounded,
        );
      case VerdictLevel.caution:
        return const _VerdictPalette(
          start: Color(0xFFD98218),
          end: Color(0xFFC25E0C),
          shadow: Color(0x33D98218),
          icon: Icons.warning_amber_rounded,
        );
      case VerdictLevel.stop:
        return const _VerdictPalette(
          start: Color(0xFFD14343),
          end: Color(0xFFA62626),
          shadow: Color(0x33D14343),
          icon: Icons.block_rounded,
        );
    }
  }
}

class _VerdictPalette {
  final Color start;
  final Color end;
  final Color shadow;
  final IconData icon;

  const _VerdictPalette({
    required this.start,
    required this.end,
    required this.shadow,
    required this.icon,
  });
}
