enum FishingType { sea, freshwater }

enum VerdictLevel { go, caution, stop }

class TideEvent {
  final String time; // 예: "05:42"
  final String label; // 예: "만조" / "간조"
  final int levelCm; // 예: 620

  const TideEvent({
    required this.time,
    required this.label,
    required this.levelCm,
  });
}

class FishingSpot {
  final String id;
  final String name;
  final String region;
  final FishingType type;
  final int nx; // 기상청 격자 X
  final int ny; // 기상청 격자 Y
  final String obsCode; // 국립해양조사원 관측소 코드 (바다용)

  const FishingSpot({
    required this.id,
    required this.name,
    required this.region,
    required this.type,
    required this.nx,
    required this.ny,
    this.obsCode = '',
  });
}

class FishingWeatherData {
  final FishingSpot spot;
  final DateTime updatedAt;
  final double temperatureC;
  final double windSpeedMs;
  final String windDirection;
  final int rainProbability; // %
  final double rainMm;
  final double waveHeightM; // 바다 전용 (민물은 0)
  final double waterTempC; // 바다 전용 (민물은 0)
  final String tideName; // 예: "7물" (바다 전용)
  final List<TideEvent> tides; // 바다 전용
  final bool hasWeatherAlert;
  final String alertText;
  final bool isSampleData;

  const FishingWeatherData({
    required this.spot,
    required this.updatedAt,
    required this.temperatureC,
    required this.windSpeedMs,
    required this.windDirection,
    required this.rainProbability,
    required this.rainMm,
    this.waveHeightM = 0,
    this.waterTempC = 0,
    this.tideName = '',
    this.tides = const [],
    this.hasWeatherAlert = false,
    this.alertText = '',
    this.isSampleData = true,
  });
}

class VerdictResult {
  final VerdictLevel level;
  final String title;
  final String subtitle;
  final List<String> reasons;

  const VerdictResult({
    required this.level,
    required this.title,
    required this.subtitle,
    required this.reasons,
  });
}
