#!/bin/bash
# ===========================================
# Vercel 배포 스크립트
# 사용법: bash deploy.sh [preview|prod]
# ===========================================

set -e

# Vercel 로그인 확인
if ! vercel whoami &> /dev/null 2>&1; then
    echo "❌ Vercel 로그인이 필요합니다."
    echo ""
    echo "🔑 토큰으로 로그인:"
    echo "  1. vercel.com/account/tokens 에서 토큰 생성"
    echo "  2. vercel login --token <YOUR_TOKEN>"
    exit 1
fi

echo "👤 Vercel 계정: $(vercel whoami)"
echo ""

MODE=${1:-preview}

if [ "$MODE" = "prod" ]; then
    echo "🚀 프로덕션 배포 중..."
    vercel --prod
else
    echo "🔍 프리뷰 배포 중..."
    vercel
fi

echo ""
echo "✅ 배포 완료!"
