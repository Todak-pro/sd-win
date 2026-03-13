# 📈 스톡 다이어리 — Windows 빌드 패키지
> by Todak-pro (forcite1@naver.com)

## 빌드 방법

### 방법 1 — build.bat 더블클릭 (실행 안될수도 있음)
자동으로 install → build → dist 폴더 오픈

### 방법 2 — 명령 프롬프트 (권장)
```cmd
npm install      ← 최초 1회 (5~10분)
npm run build    ← EXE 생성 (2~5분)
npm start        ← 개발 모드 실행
```

## 사전 조건
- Node.js 18 LTS 이상 → https://nodejs.org

## 빌드 결과 (dist/)
```
dist/
├── 스톡 다이어리 Setup 1.0.0.exe   ← 설치형
└── 스톡 다이어리 1.0.0.exe          ← 포터블
```

## 데이터 저장
`%APPDATA%\stock-diary\`  (앱 삭제 후에도 유지)
