# GPEL - 실험실 재고/주문 관리 앱

방별 재고 확인, 사용 기록, 최소 수량 주문 알림, 입고 자동 반영, 태그 검색을 지원하는 실험실 재고 관리 웹앱입니다.

## 주요 기능
- 보관 공간(방)별 재고 확인
- 사용 기록 → 재고 수량 자동 차감
- 최소 수량 이하 시 주문 권장 표시, 주문함 상태 공유
- 입고 완료 시 재고 자동 합산
- 재고가 0이면 다른 방의 같은 품목 위치 안내
- 태그 검색 (예: 팔콘튜브 · 코니칼튜브 · 50 mL 튜브)

## 우리 연구실·부서에 도입하기

### 1. 데이터베이스 만들기
- supabase.com 가입 → New project 생성 (Region: Seoul)
- Project Settings → API에서 Project URL과 anon(public) key 복사

### 2. 표 한 번에 생성
- Supabase → SQL Editor → 이 저장소의 `schema.sql` 내용을 붙여넣고 Run

### 3. 코드 복사 후 공개
- 이 저장소에서 **Use this template**(또는 Fork)로 내 저장소 만들기
- vercel.com → New Project → 만든 저장소 선택
- Environment Variables에 아래 두 값 입력 후 Deploy
  - `VITE_SUPABASE_URL` = 1단계의 Project URL
  - `VITE_SUPABASE_KEY` = 1단계의 anon(public) key

### 4. 우리 부서에 맞추기
- `src/App.jsx` 5번째 줄 `ROOMS`의 공간 이름을 우리 부서 공간으로 바꾸기
  (예: `['행정실', '회의실', '비품 창고']`)
- 앱에서 품목을 등록하며 품목별 최소 수량 입력

## 데이터와 보안
- 부서마다 데이터베이스가 따로 만들어져 다른 부서의 재고와 섞이지 않습니다.
- 재고 데이터는 각 부서의 Supabase에만 저장되며, 이 저장소에는 키나 데이터가 포함되어 있지 않습니다.
- 부서 외부 접근을 막으려면 Supabase 로그인과 접근 권한(RLS) 설정을 추가하세요.

## 문의
유해경 (한국생명공학연구원 합성생물학 연구센터)
yukiko@kribb.re.kr
