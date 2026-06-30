#!/bin/bash
set -e

# inaskアプリリポジトリを ../inask にクローン
if [ -d "../inask" ]; then
  echo "⚠️  ../inask はすでに存在します。スキップします。"
else
  echo "📦 inask をクローン中..."
  git clone https://github.com/kannakimura/inask.git ../inask
fi

# .env ファイルを作成
if [ -f "../inask/.env" ]; then
  echo "⚠️  ../inask/.env はすでに存在します。スキップします。"
else
  cp ../inask/.env.example ../inask/.env
  echo "✅ .env を作成しました"
fi

echo ""
echo "============================================"
echo "次のステップ："
echo "  1. ../inask/.env を開いてAPIキーを設定"
echo "       VOYAGE_API_KEY=your_key_here"
echo "       ANTHROPIC_API_KEY=your_key_here"
echo ""
echo "  2. 設定後、以下を実行："
echo "       docker compose up -d --build"
echo "============================================"
