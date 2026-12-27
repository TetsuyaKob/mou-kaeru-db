# mou-kaeru-db

帰宅連絡アプリAPIで使用するPostgreSQLのスキーマとFlywayマイグレーションを管理するリポジトリです。

## 役割

- テーブル定義をFlywayマイグレーションとして管理します。
- マイグレーションを含むJARをGitHub PackagesへMavenパッケージとして公開します。
- `develop`へのマイグレーション変更は開発用Neonへ適用し、`main`への変更は承認後に本番Neonへ適用します。
- APIリポジトリは公開JARをローカル開発・テスト用の依存関係として読み込み、Embedded PostgreSQLへFlywayで適用します。本番DBのマイグレーションはこのリポジトリのGitHub Actionsが担当します。

このJARはPostgreSQLサーバーやデータベースインスタンスを起動しません。APIのローカル開発時に使い捨てPostgreSQLを起動する仕組みは、APIリポジトリ側で開発専用依存関係として管理し、本番実行には含めない想定です。

## マイグレーション

テーブルごとのSQLファイルを `src/main/resources/db/migration/` に配置します。各ファイルにはFlywayのバージョン番号を付け、公開済みのマイグレーションは変更せず、新しい変更は次のバージョンとして追加してください。

```text
V1__create_users.sql
V2__create_devices.sql
```

初期スキーマでは、利用者、端末、Refresh Token、通知先、招待、デフォルト通知先、アプリ内通知、Webhookイベントの各テーブルを作成します。

全体方針・ER関係・未決事項は[テーブル定義設計書](docs/schema-design.md)を参照してください。個々のテーブル定義は同設計書からテーブルごとの文書を参照できます。

## ビルド

```powershell
.\gradlew.bat clean jar
```

生成されるJARには `db/migration` 以下のSQLが含まれます。NeonへのマイグレーションはGitHub ActionsからFlyway CLIの公式コンテナを使って実行し、GradleはJARのビルド・公開に使用します。

## GitHub Packagesへの公開

パッケージ座標は次のとおりです。

```text
io.github.tetsuyakob:mou-kaeru-db:<version>
```

パッケージ書き込み権限のあるトークンを環境変数に設定して公開します。

```powershell
$env:GITHUB_ACTOR = "<GitHubユーザー名>"
$env:GITHUB_TOKEN = "<GitHubトークン>"
.\gradlew.bat publish -Pversion=1.0.0
```

スキーマ変更ごとに新しいバージョンを発行し、公開済みのバージョンは再利用しないでください。
GitHub Actionsはブランチ名、短縮コミットSHA、実行IDを含む一意なバージョンを公開します（例: `0.1.0-develop.abcdef0.123456789.1`）。

## GitHub Actionsの設定

`.github/workflows/database-migrations.yml`は、`develop`または`main`のマイグレーション変更時にJARを公開し、対応するNeon環境へFlywayを実行します。

GitHubリポジトリの **Settings → Environments** で`development`と`production`環境を作成し、それぞれに次のSecretsを設定してください。値は環境ごとに異なるNeon接続情報とし、`FLYWAY_URL`には証明書検証を有効にしたJDBC URL（`sslmode=verify-full`）を使用します。DDL権限を持つ専用のマイグレーション用ユーザーを使い、アプリ実行用ユーザーと分離してください。

| Environment | 適用ブランチ | Secrets |
|---|---|---|
| `development` | `develop` | `FLYWAY_URL`、`FLYWAY_USER`、`FLYWAY_PASSWORD` |
| `production` | `main` | `FLYWAY_URL`、`FLYWAY_USER`、`FLYWAY_PASSWORD` |

`production`環境にはRequired reviewersを設定し、本番適用前の承認を必須にしてください。公開JARをAPIリポジトリから取得できるよう、GitHub PackagesでAPIリポジトリにread権限を付与するか、パッケージを公開設定にしてください。

## スキーマ設計上の確認事項

API側の仕様には未決事項が残っています。現在の初期定義では、1利用者につきLINE Login subjectは1つ、通知先の状態は文字列、通知表示データはJSONBと仮定しています。API仕様確定後、正式リリース前にこれらの前提を確認してください。

アカウント削除時の処理とWebhookイベントの処理状態は、現時点ではこの初期スキーマに含めていません。`updated_at` の更新、期限切れ通知とWebhookイベントIDの削除はAPI側で行います。
