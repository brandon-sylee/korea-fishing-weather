import 'package:flutter/material.dart';
import '../models/fishing_weather.dart';

class TideTimeline extends StatelessWidget {
  final String tideName;
  final List<TideEvent> tides;

  const TideTimeline({
    super.key,
    required this.tideName,
    required this.tides,
  });

  @override
  Widget build(BuildContext context) {
    if (tides.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE3E9F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '오늘의 물때',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14212E),
                  ),
                ),
                if (tideName.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4F5),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      tideName,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0A6C74),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: tides.map((tide) {
                final isHigh = tide.label == '만조';
                return Expanded(
                  child: Column(
                    children: [
                      Text(
                        tide.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isHigh
                              ? const Color(0xFF0A6C74)
                              : const Color(0xFF6B7C8D),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isHigh
                              ? const Color(0xFF0A6C74)
                              : const Color(0xFF9FB0C0),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        tide.time,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF14212E),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${tide.levelCm}cm',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF7B8998),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
