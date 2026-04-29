# Rails 8 + Docker + MySQL

Rails 8 アプリを Docker Compose で起動できるようにしています。Web アプリと MySQL をまとめて立ち上げられます。

## 起動

```bash
docker compose up --build
```

初回起動時は `bin/docker-entrypoint` が `db:prepare` を実行します。起動後は http://localhost:3000 で確認できます。

## 停止

```bash
docker compose down
```

DB データも消したい場合:

```bash
docker compose down -v
```

## テスト

```bash
docker compose run --rm web bin/rails db:prepare test
```

## 主な構成

- `compose.yml`: Rails と MySQL の開発用 Compose 定義
- `Dockerfile.dev`: 開発用 Ruby イメージ
- `bin/docker-entrypoint`: Rails 起動前の DB 準備
