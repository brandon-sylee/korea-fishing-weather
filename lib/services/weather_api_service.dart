import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/fishing_weather.dart';

class WeatherApiService {
  static String _safeEnv(String key) {
    try {
      if (!dotenv.isInitialized) return '';
      return dotenv.env[key]?.trim() ?? '';
    } catch (_) {
      return '';
    }
  }

  static String get _kmaKey => _safeEnv('DATA_GO_KR_KMA_KEY');
  static String get _khoaKey => _safeEnv('DATA_GO_KR_KHOA_KEY');

  static bool get hasApiKeys => _kmaKey.isNotEmpty;

  static const List<FishingSpot> sampleSpots = [
    FishingSpot(
      id: 'incheon-yeongheung',
      name: '영흥도 진두항',
      region: '인천 옹진',
      type: FishingType.sea,
      nx: 51,
      ny: 121,
      obsCode: 'DT_0001',
    ),
    FishingSpot(
      id: 'taean-anjin',
      name: '태안 안면도',
      region: '충남 태안',
      type: FishingType.sea,
      nx: 48,
      ny: 109,
      obsCode: 'DT_0025',
    ),
    FishingSpot(
      id: 'busan-gijang',
      name: '기장 대변항',
      region: '부산 기장',
      type: FishingType.sea,
      nx: 100,
      ny: 77,
      obsCode: 'DT_0005',
    ),
    FishingSpot(
      id: 'yongin-idong',
      name: '이동저수지',
      region: '경기 용인',
      type: FishingType.freshwater,
      nx: 63,
      ny: 118,
    ),
    FishingSpot(
      id: 'yangpyeong-namhan',
      name: '양평 남한강변',
      region: '경기 양평',
      type: FishingType.freshwater,
      nx: 69,
      ny: 125,
    ),
  ];

  static Future<FishingWeatherData> fetchWeather(FishingSpot spot) async {
    // 키가 아직 입력되지 않은 경우 1차 샘플(더미) 데이터 반환
    if (_kmaKey.isEmpty) {
      await Future.delayed(const Duration(milliseconds: 250));
      return _mockData(spot);
    }

    // TODO: 공공데이터포털 API 키 입력 후 아래 실제 호출 로직을 활성화하세요.
    // 1) 기상청 단기예보 (nx: spot.nx, ny: spot.ny, serviceKey: _kmaKey)
    //    https://apis.data.go.kr/1360000/VilageFcstInfoService_2.0/getVilageFcst
    // 2) 기상특보 조회 (serviceKey: _kmaKey)
    // 3) 바다낚시인 경우 국립해양조사원 조석예보 (obsCode: spot.obsCode, ServiceKey: _khoaKey)
    //    https://www.khoa.go.kr/api/oceangrid/tideObsPreTab/search.do

    return _mockData(spot);
  }

  static FishingWeatherData _mockData(FishingSpot spot) {
    final now = DateTime.now();

    switch (spot.id) {
      case 'incheon-yeongheung':
        return FishingWeatherData(
          spot: spot,
          updatedAt: now,
          temperatureC: 11.4,
          windSpeedMs: 3.6,
          windDirection: '서남서',
          rainProbability: 10,
          rainMm: 0.0,
          waveHeightM: 0.5,
          waterTempC: 12.1,
          tideName: '7물',
          tides: const [
            TideEvent(time: '04:18', label: '간조', levelCm: 145),
            TideEvent(time: '10:32', label: '만조', levelCm: 760),
            TideEvent(time: '16:51', label: '간조', levelCm: 192),
            TideEvent(time: '23:05', label: '만조', levelCm: 718),
          ],
          isSampleData: true,
        );
      case 'taean-anjin':
        return FishingWeatherData(
          spot: spot,
          updatedAt: now,
          temperatureC: 10.2,
          windSpeedMs: 6.4,
          windDirection: '북서',
          rainProbability: 30,
          rainMm: 0.0,
          waveHeightM: 1.1,
          waterTempC: 11.8,
          tideName: '8물',
          tides: const [
            TideEvent(time: '03:52', label: '간조', levelCm: 130),
            TideEvent(time: '10:04', label: '만조', levelCm: 640),
            TideEvent(time: '16:22', label: '간조', levelCm: 168),
            TideEvent(time: '22:40', label: '만조', levelCm: 612),
          ],
          isSampleData: true,
        );
      case 'busan-gijang':
        return FishingWeatherData(
          spot: spot,
          updatedAt: now,
          temperatureC: 13.8,
          windSpeedMs: 10.2,
          windDirection: '북동',
          rainProbability: 60,
          rainMm: 3.5,
          waveHeightM: 1.8,
          waterTempC: 15.2,
          tideName: '7물',
          tides: const [
            TideEvent(time: '02:40', label: '간조', levelCm: 34),
            TideEvent(time: '08:55', label: '만조', levelCm: 122),
            TideEvent(time: '15:10', label: '간조', levelCm: 28),
            TideEvent(time: '21:20', label: '만조', levelCm: 116),
          ],
          hasWeatherAlert: true,
          alertText: '풍랑주의보 발효 (샘플)',
          isSampleData: true,
        );
      case 'yongin-idong':
        return FishingWeatherData(
          spot: spot,
          updatedAt: now,
          temperatureC: 9.5,
          windSpeedMs: 2.4,
          windDirection: '남동',
          rainProbability: 10,
          rainMm: 0.0,
          isSampleData: true,
        );
      default:
        return FishingWeatherData(
          spot: spot,
          updatedAt: now,
          temperatureC: 7.2,
          windSpeedMs: 5.1,
          windDirection: '북서',
          rainProbability: 50,
          rainMm: 1.0,
          isSampleData: true,
        );
    }
  }
}
