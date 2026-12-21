# テーブル定義設計書

## 1. 目的と位置付け

本書は、帰宅連絡アプリAPI向けPostgreSQLスキーマの構成、共通方針、関連するテーブル定義書への索引です。実際に適用される定義は `src/main/resources/db/migration/` 配下のFlywayマイグレーションです。

API側の仕様には未決事項があるため、初期マイグレーションには暫定の設計判断が含まれます。API仕様との合意前に本番環境へ適用しないでください。確定後に内容を変更する場合は、適用済みマイグレーションを編集せず、新しいバージョンを追加します。

## 2. 共通方針

- 主キーにはアプリケーションで生成する `UUID` を使用します。
- 日時は `TIMESTAMPTZ` で保存します。PostgreSQL接続セッションとアプリケーションではUTCを基本とします。
- Refresh Tokenと招待トークンは、トークン本文ではなくハッシュを保存します。
- 帰宅連絡本文、現在地、自宅位置、帰宅予定、送信履歴はPostgreSQLに保存しません。一時的な送信データはAPI側のRedisで扱います。
- アプリ内通知とWebhookイベントIDの期限切れデータはAPI側で削除します。期限日時を設定するだけでは自動削除されません。

## 3. テーブル定義

| テーブル | 定義書 | Flywayマイグレーション |
|---|---|---|
| `users` | [利用者](schema/users.md) | `V1__create_users.sql` |
| `devices` | [端末](schema/devices.md) | `V2__create_devices.sql` |
| `refresh_tokens` | [Refresh Token](schema/refresh-tokens.md) | `V3__create_refresh_tokens.sql` |
| `recipients` | [通知先](schema/recipients.md) | `V4__create_recipients.sql` |
| `invitations` | [招待](schema/invitations.md) | `V5__create_invitations.sql` |
| `default_recipients` | [デフォルト通知先](schema/default-recipients.md) | `V6__create_default_recipients.sql` |
| `in_app_notifications` | [アプリ内通知](schema/in-app-notifications.md) | `V7__create_in_app_notifications.sql` |
| `webhook_events` | [Webhookイベント](schema/webhook-events.md) | `V8__create_webhook_events.sql` |

## 4. ER関係

```mermaid
erDiagram
    USERS {
        UUID id PK
    }
    DEVICES {
        UUID id PK
        UUID user_id FK
    }
    REFRESH_TOKENS {
        UUID id PK
        UUID user_id FK
        UUID device_id FK
        UUID rotated_to_token_id FK
    }
    RECIPIENTS {
        UUID id PK
        UUID user_id FK
    }
    DEFAULT_RECIPIENTS {
        UUID user_id PK, FK
        UUID recipient_id PK, FK
    }
    INVITATIONS {
        UUID id PK
        UUID user_id FK
    }
    IN_APP_NOTIFICATIONS {
        UUID id PK
        UUID user_id FK
    }
    WEBHOOK_EVENTS {
        TEXT event_id PK
    }

    USERS ||--o{ DEVICES : owns
    DEVICES ||--o{ REFRESH_TOKENS : has
    REFRESH_TOKENS o|--o{ REFRESH_TOKENS : rotates_to
    USERS ||--o{ RECIPIENTS : has
    USERS ||--o{ DEFAULT_RECIPIENTS : configures
    RECIPIENTS ||--o{ DEFAULT_RECIPIENTS : selected_as
    USERS ||--o{ INVITATIONS : creates
    USERS ||--o{ IN_APP_NOTIFICATIONS : receives
```

`refresh_tokens` は利用者と端末の組み合わせを外部キーで参照します。ローテーション先も同一利用者・同一端末のトークンに限定します。デフォルト通知先は、同じ利用者に属する通知先のみ登録できます。

## 5. 外部キーと削除

外部キーの削除動作は明示していないため、PostgreSQLの既定である `NO ACTION` です。関連レコードを削除する順序やアカウント削除時の扱いは、API側の削除仕様を確定してから決定します。現時点ではカスケード削除を前提にしません。

## 6. 未決事項

- LINE Login主体とアプリ利用者の対応（1対1か複数主体か）。
- 端末IDの生成・端末単位の識別方法、ログアウト済み情報の保持期間。
- Refresh Tokenの有効期間、失効・ローテーション後の保持期間、再利用時の処理。
- 通知先状態の許容値、削除と無効化の区別、同じLINE主体の再登録方法。
- 招待の対象者制約と、招待受理・LINE followイベントの競合処理。
- 通知の種類・重要度の値、通知JSONのスキーマ。
- Webhookイベントの処理状態、失敗時の再処理と重複排除の詳細。
- アカウント削除時の関連データ削除範囲、削除方式、再開方法。
- API起動時にmigrationを適用する環境（開発のみか、本番も含むか）。
- 本番PostgreSQLの提供先。Neonは候補だが未確定。
