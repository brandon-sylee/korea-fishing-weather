import 'package:flutter/material.dart';
import '../models/fishing_weather.dart';
import '../services/verdict_engine.dart';
import '../services/weather_api_service.dart';
import '../widgets/metric_grid.dart';
import '../widgets/tide_timeline.dart';
import '../widgets/verdict_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FishingType _selectedType = FishingType.sea;
  late FishingSpot _selectedSpot;
  Future<FishingWeatherData>? _weatherFuture;

  @override
  void initState() {
    super.initState();
    _selectedSpot = _spotsForType(_selectedType).first;
    _loadWeather();
  }

  List<FishingSpot> _spotsForType(FishingType type) {
    return WeatherApiService.sampleSpots
        .where((spot) => spot.type == type)
        .toList();
  }

  void _onTypeChanged(FishingType type) {
    if (_selectedType == type) return;
    setState(() {
      _selectedType = type;
      _selectedSpot = _spotsForType(type).first;
      _loadWeather();
    });
  }

  void _onSpotChanged(FishingSpot spot) {
    setState(() {
      _selectedSpot = spot;
      _loadWeather();
    });
  }

  void _loadWeather() {
    _weatherFuture = WeatherApiService.fetchWeather(_selectedSpot);
  }

  @override
  Widget build(BuildContext context) {
    final spots = _spotsForType(_selectedType);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F6F9),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          '낚시해도될까',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          IconButton(
            tooltip: '새로고침',
            onPressed: () => setState(_loadWeather),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(_loadWeather);
          await _weatherFuture;
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _buildTypeToggle(),
            const SizedBox(height: 12),
            _buildSpotChips(spots),
            const SizedBox(height: 16),
            FutureBuilder<FishingWeatherData>(
              future: _weatherFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError || !snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(
                      child: Text('날씨 정보를 불러오지 못했습니다. 다시 시도해 주세요.'),
                    ),
                  );
                }

                final data = snapshot.data!;
                final verdict = VerdictEngine.evaluate(data);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.isSampleData)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F4F5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          WeatherApiService.hasApiKeys
                              ? 'API 키 감지됨 · 현재는 샘플 응답 표시 중'
                              : '샘플 데이터 모드 · .env에 공공데이터포털 키를 넣으면 실연동됩니다.',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF0A6C74),
                          ),
                        ),
                      ),
                    VerdictBanner(verdict: verdict),
                    const SizedBox(height: 14),
                    MetricGrid(data: data),
                    if (data.spot.type == FishingType.sea) ...[
                      const SizedBox(height: 14),
                      TideTimeline(tideName: data.tideName, tides: data.tides),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE3E9F0),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TypeTab(
              label: '바다낚시',
              icon: Icons.waves_rounded,
              selected: _selectedType == FishingType.sea,
              onTap: () => _onTypeChanged(FishingType.sea),
            ),
          ),
          Expanded(
            child: _TypeTab(
              label: '민물낚시',
              icon: Icons.landscape_rounded,
              selected: _selectedType == FishingType.freshwater,
              onTap: () => _onTypeChanged(FishingType.freshwater),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpotChips(List<FishingSpot> spots) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: spots.map((spot) {
          final isSelected = spot.id == _selectedSpot.id;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(spot.name),
              selected: isSelected,
              onSelected: (_) => _onSpotChanged(spot),
              selectedColor: const Color(0xFF0A6C74),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF2C3E50),
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF0A6C74)
                    : const Color(0xFFD5DEE8),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _TypeTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TypeTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected
                  ? const Color(0xFF0A6C74)
                  : const Color(0xFF5F6E7E),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: selected
                    ? const Color(0xFF0A6C74)
                    : const Color(0xFF5F6E7E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
