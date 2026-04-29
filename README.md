# Company Landing Page (MVP)

PRD 1.0에 따른 **단일 정적 랜딩 페이지**입니다. 백엔드·CMS 없이 정적 파일만으로 배포할 수 있습니다.

## 구성

| 파일 | 설명 |
|------|------|
| `index.html` | 섹션: 히어로, 가치 3개, 파트너용 블러브, 연락/주소, 문의 폼, 푸터(법무 플레이스홀더) |
| `styles.css` | 모바일 퍼스트, 320px 폭 기준 가로 스크롤 방지 |
| `scripts.js` | 연도 표기, GA4(플레이스홀더가 아닐 때만 로드) |
| `assets/og-image.svg` | OG/Twitter용 1200×630 비율 이미지(배포 전 PNG 교체 권장) |

## 배포 전 필수 교체

1. **상호·카피**: `index.html`의 `샘플컴퍼니`, 연락처, 주소.
2. **절대 URL**: `og:url`, `og:image`, `twitter:image`, `canonical`, 파트너 블러브 내 URL을 실제 도메인으로 변경.
3. **문의 폼**: `form`의 `action`을 Formspree 등 제3자 엔드포인트로 설정 (현재 `YOUR_FORM_ID` 플레이스홀더).
4. **GA4**: `scripts.js`의 `GA_MEASUREMENT_ID`를 실제 `G-XXXXXXXXXX`로 변경. 플레이스홀더(`REPLACE`)가 있으면 **요청을 보내지 않음**(N2: JS 없이 본문 읽기 가능).

## 분석 ID (문서화)

- **파일**: `scripts.js` → 변수 `GA_MEASUREMENT_ID`
- **환경 변수 예시**: `.env.example`의 `GA_MEASUREMENT_ID` (정적 호스팅 시 CI/문서용; 브라우저에 자동 주입되지는 않음)

## UTM 규칙 (MVP)

인쇄물·디지털 링크에 동일 패턴을 쓰면 대시보드에서 채널을 구분하기 쉽습니다.

- **utm_source**: `print` \| `email` \| `card` \| `referral` 등
- **utm_medium**: `offline` \| `signature` \| `social`
- **utm_campaign**: `launch_2026`처럼 캠페인 슬러그(소문자·언더스코어)

예: `https://example.com/?utm_source=card&utm_medium=offline&utm_campaign=launch_2026`

## 폼 / 스팸 (M2)

- **허니팟**: `_gotcha` 숨김 필드 + CSS `honeypot`(봇이 채우면 Formspree 등에서 차단 가능).
- **추가**: Formspree 대시보드에서 reCAPTCHA 등 제공 옵션을 검토하세요.
- **대체 연락**: 히어로·푸터·폼 하단에 `tel:` / `mailto:` 유지(PRD 리스크: 서드폼 장애).

## 스테이징에서 폼 검증 (AC2)

1. Formspree(또는 대체 서비스)에서 스테이징용 폼을 만들고 `action` URL을 반영합니다.
2. 아래와 같이 테스트 제출 후 제공자 확인 메일 또는 시트 행을 수동 확인합니다.

```xml
<FormTestFixture>
  <Field name="name">Test User</Field>
  <Field name="email">test@example.com</Field>
  <Field name="message">Smoke test from QA</Field>
</FormTestFixture>
```

## 자동 테스트 (Playwright)

```bash
npm install
npx playwright install
npm test
```

- `/` 로드 시 **히어로 h1** 및 **primary CTA**(“프로젝트 문의하기”) 가시성 확인.
- 뷰포트 **320px** 에서 `documentElement.scrollWidth <= clientWidth` 확인(AC1).

## OG 이미지 참고

- 권장: **1200×630 PNG** 를 `/assets/og-image.png` 등으로 호스팅하고 메타 태그를 해당 절대 URL로 변경.
- 일부 메신저/크롤러는 SVG 미리보기를 약하게 지원합니다.

## 수동 QA (출하 전)

- [ ] iOS Safari, Android Chrome: 히어로 가독성, CTA가 폴드 근처 또는 한 스크롤 내(M1).
- [ ] DNS·HTTPS, 개인정보처리방침 링크(폼으로 개인정보 수집 시) 런칭 체크리스트 반영.

## 로컬 미리보기

```bash
npx --yes serve .
```

원하는 포트로 접속해 확인합니다.

## GitHub에 새 저장소로 올리기

1. [GitHub CLI](https://cli.github.com/) 설치 후 한 번만 로그인합니다.

```bash
gh auth login
```

2. 프로젝트 루트에서 아래 중 하나를 실행합니다.

```powershell
# 비공개 저장소면 -Private 추가
pwsh -File .\tools\setup-github-remote.ps1 -RepoName "원하는-저장소-이름"
```

원격만 이미 있는 경우: `git remote add origin https://github.com/<계정>/<저장소>.git` 후 `git push -u origin main`.
