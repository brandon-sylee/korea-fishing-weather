# 낚시해도될까 (Flutter 1차 샘플)

바다낚시·민물낚시 날씨와 물때를 바탕으로 **가도 됨 / 주의 / 비추**를 한눈에 보여주는 1차 MVP 샘플입니다.

## 실행 방법
1. 새 Flutter 프로젝트 생성 또는 기존 프로젝트에 이 폴더의 `lib/`, `pubspec.yaml`, `.env` 파일을 덮어씌웁니다.
   ```bash
   flutter create fishing_weather
   # 압축 해제한 파일들을 fishing_weather 폴더에 복사
   cd fishing_weather
   flutter pub get
   flutter run
   ```
2. API 키가 비어 있는 동안에는 **자동으로 샘플 데이터**로 동작합니다.
3. 공공데이터포털(`data.go.kr`)에서 API 키를 발급받은 뒤 `.env` 파일에 입력하면 실제 API 연동 준비가 완료됩니다.

## 폴더 구조
- `lib/main.dart`: 앱 진입점 및 테마(Material 3)
- `lib/models/fishing_weather.dart`: 바다/민물 데이터 모델 & 판정 등급
- `lib/services/verdict_engine.dart`: 출조 가능 여부 판정 로직
- `lib/services/weather_api_service.dart`: API 키 감지 + 더미 데이터 / 실연동 스켈레톤
- `lib/screens/home_screen.dart`: 메인 화면 (바다/민물 탭, 포인트 전환, 새로고침)
- `lib/widgets/`: 판정 배너, 핵심 수치 카드, 물때 타임라인 위젯

## 다음 연동 포인트
`lib/services/weather_api_service.dart` 내 `TODO` 주석 위치에:
- 기상청 단기예보 조회서비스 (`getVilageFcst`)
- 기상청 기상특보 조회서비스
- 국립해양조사원 조석예보 (`tideObsPreTab`)
응답 JSON 파싱을 연결하면 즉시 실서비스 데이터로 전환됩니다.

## GitHub Actions로 자동 APK 빌드하기
1. GitHub에 새 저장소(Repository)를 만들고, 이 폴더 안의 파일들을 모두 업로드(`push`)합니다. (`.github/workflows/build_apk.yml` 포함)
2. GitHub 저장소 상단의 **Actions** 탭에서 **Build Android APK** 워크플로가 자동 실행되는지 확인합니다.
3. 빌드가 끝나면 **Artifacts → `fishing-weather-debug-apk`**를 내려받아 압축 해제 후 `.apk`를 안드로이드 폰에 설치합니다.
4. 나중에 공공데이터포털 API 키를 발급받으면 저장소의 **Settings → Secrets and variables → Actions**에 `DATA_GO_KR_KMA_KEY`, `DATA_GO_KR_KHOA_KEY`를 등록해 두면 됩니다.
