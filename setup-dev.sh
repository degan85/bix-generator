#!/bin/bash
# ===========================================
# bix-generator 개발 환경 셋업 스크립트
# 핸드폰 SSH 접속 → 서버 개발용
# ===========================================

set -e

echo "🔧 bix-generator 개발 환경 셋업 시작..."
echo ""

# --- 1. Node.js (nvm) ---
if command -v node &> /dev/null; then
    echo "✅ Node.js $(node -v) 이미 설치됨"
else
    echo "📦 Node.js 설치 중 (nvm)..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    nvm install 20
    nvm use 20
    echo "✅ Node.js $(node -v) 설치 완료"
fi

# --- 2. Git 설정 확인 ---
if git config --global user.name &> /dev/null; then
    echo "✅ Git 사용자: $(git config --global user.name)"
else
    echo ""
    echo "⚠️  Git 사용자 설정이 필요합니다:"
    echo "  git config --global user.name \"이름\""
    echo "  git config --global user.email \"이메일\""
    echo ""
fi

# --- 3. Vercel CLI ---
if command -v vercel &> /dev/null; then
    echo "✅ Vercel CLI $(vercel --version) 이미 설치됨"
else
    echo "📦 Vercel CLI 설치 중..."
    npm install -g vercel
    echo "✅ Vercel CLI 설치 완료"
fi

# --- 4. 프로젝트 의존성 설치 ---
if [ -f "package.json" ]; then
    echo "📦 npm 의존성 설치 중..."
    npm install
    echo "✅ 의존성 설치 완료"
fi

# --- 5. 환경 변수 확인 ---
if [ ! -f ".env" ]; then
    echo ""
    echo "⚠️  .env 파일이 없습니다!"
    echo "  .env.example을 참고하여 .env 파일을 생성하세요:"
    echo "  cp .env.example .env"
    echo "  그 후 실제 값을 입력하세요."
    echo ""
fi

echo ""
echo "============================================"
echo "✅ 셋업 완료!"
echo ""
echo "📱 핸드폰에서 개발하는 방법:"
echo "  1. SSH 앱으로 이 서버에 접속"
echo "  2. cd $(pwd)"
echo "  3. npm run dev  → 개발 서버 시작"
echo "  4. bash deploy.sh → Vercel 배포"
echo ""
echo "🔑 Vercel 로그인 (처음 한번):"
echo "  vercel login --token <YOUR_TOKEN>"
echo "  (토큰 생성: vercel.com/account/tokens)"
echo "============================================"
