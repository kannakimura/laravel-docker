# laravel-docker

汎用Laravel Docker環境。PHP 8.3 + Nginx + PostgreSQL(pgvector) + Redis。

## 使い方

```bash
cp .env.example .env
docker compose up -d
```

- アプリ: http://localhost:8080
- DB: localhost:5432
- Redis: localhost:6379

## Laravelアプリの配置

`../src/` にLaravelプロジェクトを配置する。

## 別プロジェクトで使う場合

このリポジトリをcloneして`../src/`に対象のLaravelプロジェクトを配置するだけ。
