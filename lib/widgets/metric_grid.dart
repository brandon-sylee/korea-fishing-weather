import 'package:flutter/material.dart';
import '../models/fishing_weather.dart';

class MetricGrid extends StatelessWidget {
  final FishingWeatherData data;

  const MetricGrid({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final isSea = data.spot.type == FishingType.sea;

    final items = <_MetricItem>[
      _MetricItem(
        icon: Icons.air_rounded,
        label: '풍속 · 풍향',
        value: '${data.windSpeedMs.toStringAsFixed(1)} m/s',
        sub: data.windDirection,
      ),
      _MetricItem(
        icon: Icons.umbrella_rounded,
        label: '강수확률',
        value: '${data.rainProbability}%',
        sub: data.rainMm > 0 ? '${data.rainMm.toStringAsFixed(1)} mm' : '비 없음',
      ),
      _MetricItem(
        icon: Icons.thermostat_rounded,
        label: '기온',
        value: '${data.temperatureC.toStringAsFixed(1)}°C',
        sub: isSea ? '수온 ${data.waterTempC.toStringAsFixed(1)}°C' : '민물 체감',
      ),
      if (isSea)
        _MetricItem(
          icon: Icons.waves_rounded,
          label: '파고',
          value: '${data.waveHeightM.toStringAsFixed(1)} m',
          sub: data.tideName.isNotEmpty ? data.tideName : '조석 정보',
        )
      else
        const _MetricItem(
          icon: Icons.explore_rounded,
          label: '캐스팅 팁',
          value: '맞바람 주의',
          sub: '찌·루어 무게 조정',
        ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE3E9F0)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      item.icon,
                      size: 18,
                      color: const Color(0xFF0A6C74),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF5F6E7E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  item.value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14212E),
                  ),
                ),
                Text(
                  item.sub,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7B8998),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MetricItem {
  final IconData icon;
  final String label;
  final String value;
  final String sub;

  const _MetricItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.sub,
  });
}
