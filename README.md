# inask-docker

Innask（社内FAQ自動生成・検索ツール）のデモ環境を立ち上げるための Docker 設定リポジトリです。

---

## 事前準備

以下を先にインストールしてください。

### Docker Desktop

Mac の場合、[Docker Desktop の公式サイト](https://www.docker.com/products/docker-desktop/)からダウンロードしてインストールします。

インストール後、Docker Desktop アプリを起動してください（メニューバーにクジラのアイコンが表示されれば OK です）。

### API キー

以下の2つを取得しておいてください。

- **Voyage AI の API キー**：[https://www.voyageai.com/](https://www.voyageai.com/) でアカウント作成 → ダッシュボードから取得
- **Anthropic の API キー**：[https://console.anthropic.com/](https://console.anthropic.com/) でアカウント作成 → API Keys から取得

---

## セットアップ手順

ターミナルを開いて、以下のコマンドを順番に実行してください。

### 1. このリポジトリをクローン

```bash
git clone https://github.com/kannakimura/inask-docker.git
```

### 2. クローンしたフォルダに移動

```bash
cd inask-docker
```

### 3. セットアップスクリプトを実行

アプリ本体の自動クローンと `.env` ファイルの作成を行います。

```bash
./setup.sh
```

実行後、以下のようなフォルダ構成になります。

```
任意のフォルダ/
├── inask-docker/   ← 今いる場所（Docker 設定）
└── inask/          ← アプリ本体（自動でクローンされました）
```

### 4. API キーを設定

`../inask/.env` ファイルをテキストエディタで開き、以下の2行を書き換えます。

```
VOYAGE_API_KEY=your_voyage_api_key_here     ← ここを取得したキーに変更
ANTHROPIC_API_KEY=your_anthropic_api_key_here  ← ここを取得したキーに変更
```

> **ヒント**: Mac の場合、ターミナルで `open ../inask/.env` と入力するとデフォルトのエディタで開けます。

### 5. Docker コンテナを起動

```bash
docker compose up -d --build
```

> 初回はイメージのダウンロード・ビルドに **5〜10分** かかります。  
> 完了すると `✔ Container laravel_app Started` のような表示が出ます。

### 6. Composer パッケージをインストール

```bash
docker compose exec app composer install
```

### 7. アプリケーションキーを生成

```bash
docker compose exec app php artisan key:generate
```

### 8. データベースをセットアップ

```bash
docker compose exec app php artisan migrate
```

### 9. デモデータを投入

サンプルドキュメント3件とデモ用ログインアカウントを作成します。  
Voyage AI でベクトルを生成するため **30秒〜1分** ほどかかります。

```bash
docker compose exec app php artisan db:seed
```

投入されるサンプルドキュメント：
- 就業規則（有給休暇・フレックス・テレワークなど）
- 経費精算ガイドライン（精算フロー・交通費・接待費など）
- オンボーディングガイド（入社初日・使用ツール・福利厚生など）

### 10. フロントエンドをビルド

```bash
docker compose exec app npm install && docker compose exec app npm run build
```

### 11. ブラウザでアクセス

[http://localhost:8080/login](http://localhost:8080/login) を開いてください。

---

## ログイン情報

デモ用アカウントは手順9の `db:seed` で自動作成されています。

| 項目 | 値 |
|---|---|
| メールアドレス | `demo@innask.local` |
| パスワード | `password` |

---

## 使い方

詳しい使い方は [Innask の README](https://github.com/kannakimura/inask) を参照してください。

---

## コンテナの停止・再起動

### 停止する

```bash
docker compose down
```

### 再起動する（2回目以降の起動）

```bash
docker compose up -d
```

> 2回目以降は `--build` は不要です。手順6〜10も不要です。

### データをすべてリセットする

```bash
docker compose down -v
```

> `-v` をつけるとデータベースのデータも削除されます。  
> リセット後に再度使う場合は手順8〜10を実行してください。

---

## よくあるエラー

### `Cannot connect to the Docker daemon`

Docker Desktop が起動していません。アプリを開いてクジラアイコンがメニューバーに表示されるのを待ってから再試行してください。

### `Error response from daemon: port is already allocated`

8080番ポートが他のアプリに使われています。他のDockerコンテナが動いていないか確認して `docker compose down` してから再実行してください。

### `SQLSTATE[08006] Connection refused`

データベースの起動が間に合っていない場合があります。10秒ほど待ってから再実行してください。

### `./setup.sh: Permission denied`

```bash
chmod +x setup.sh
./setup.sh
```

を実行してください。
