import '../models/fishing_weather.dart';

class VerdictEngine {
  static VerdictResult evaluate(FishingWeatherData data) {
    final reasons = <String>[];

    if (data.hasWeatherAlert) {
      return VerdictResult(
        level: VerdictLevel.stop,
        title: '오늘은 쉬어가세요',
        subtitle: data.alertText.isNotEmpty
            ? data.alertText
            : '기상특보가 발효되어 안전을 위해 출조를 권장하지 않습니다.',
        reasons: [data.alertText.isNotEmpty ? data.alertText : '기상특보 발효'],
      );
    }

    if (data.spot.type == FishingType.sea) {
      return _evaluateSea(data, reasons);
    } else {
      return _evaluateFreshwater(data, reasons);
    }
  }

  static VerdictResult _evaluateSea(
    FishingWeatherData data,
    List<String> reasons,
  ) {
    var level = VerdictLevel.go;

    if (data.windSpeedMs >= 9.0) {
      level = VerdictLevel.stop;
      reasons.add('강풍 (${data.windSpeedMs.toStringAsFixed(1)}m/s)');
    } else if (data.windSpeedMs >= 5.0) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('바람 약간 강함 (${data.windSpeedMs.toStringAsFixed(1)}m/s)');
    }

    if (data.waveHeightM >= 1.5) {
      level = VerdictLevel.stop;
      reasons.add('높은 파고 (${data.waveHeightM.toStringAsFixed(1)}m)');
    } else if (data.waveHeightM >= 0.8) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('파고 주의 (${data.waveHeightM.toStringAsFixed(1)}m)');
    }

    if (data.rainMm >= 5.0) {
      level = VerdictLevel.stop;
      reasons.add('강수량 많음 (${data.rainMm.toStringAsFixed(1)}mm)');
    } else if (data.rainProbability >= 50) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('강수확률 높음 (${data.rainProbability}%)');
    }

    return _buildResult(level, reasons, isSea: true);
  }

  static VerdictResult _evaluateFreshwater(
    FishingWeatherData data,
    List<String> reasons,
  ) {
    var level = VerdictLevel.go;

    if (data.windSpeedMs >= 7.0) {
      level = VerdictLevel.stop;
      reasons.add('캐스팅 어려운 강풍 (${data.windSpeedMs.toStringAsFixed(1)}m/s)');
    } else if (data.windSpeedMs >= 4.0) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('바람 주의 (${data.windSpeedMs.toStringAsFixed(1)}m/s)');
    }

    if (data.rainMm >= 5.0) {
      level = VerdictLevel.stop;
      reasons.add('강수량 많음 (${data.rainMm.toStringAsFixed(1)}mm)');
    } else if (data.rainProbability >= 50) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('비 소식 (${data.rainProbability}%)');
    }

    if (data.temperatureC <= 0) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('영하권 기온 (${data.temperatureC.toStringAsFixed(1)}°C)');
    } else if (data.temperatureC >= 33) {
      level = _worse(level, VerdictLevel.caution);
      reasons.add('폭염 주의 (${data.temperatureC.toStringAsFixed(1)}°C)');
    }

    return _buildResult(level, reasons, isSea: false);
  }

  static VerdictResult _buildResult(
    VerdictLevel level,
    List<String> reasons, {
    required bool isSea,
  }) {
    switch (level) {
      case VerdictLevel.go:
        return VerdictResult(
          level: level,
          title: '낚시해도 됩니다!',
          subtitle: isSea
              ? '바람과 파고가 잔잔해 출조하기 좋은 컨디션입니다.'
              : '바람과 날씨가 안정적이라 편안하게 즐기기 좋습니다.',
          reasons: const ['바람 양호', '강수 걱정 낮음'],
        );
      case VerdictLevel.caution:
        return VerdictResult(
          level: level,
          title: '주의해서 출조하세요',
          subtitle: '여건이 다소 까다롭습니다. 채비와 방수·방풍 장비를 챙기세요.',
          reasons: reasons,
        );
      case VerdictLevel.stop:
        return VerdictResult(
          level: level,
          title: '오늘은 비추합니다',
          subtitle: '안전사고 위험이 높거나 낚시가 어려운 날씨입니다.',
          reasons: reasons,
        );
    }
  }

  static VerdictLevel _worse(VerdictLevel a, VerdictLevel b) {
    return a.index >= b.index ? a : b;
  }
}
