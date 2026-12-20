# `devices` — 端末

Flywayマイグレーション: [`V2__create_devices.sql`](../../src/main/resources/db/migration/V2__create_devices.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | 端末ID |
| `user_id` | UUID | 不可 | `users.id` への外部キー | 所有者 |
| `is_current` | BOOLEAN | 不可 | `FALSE` | 利用者の現在端末か |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 登録日時 |
| `last_seen_at` | TIMESTAMPTZ | 可 | なし | 最終利用日時 |
| `logged_out_at` | TIMESTAMPTZ | 可 | なし | ログアウト日時 |

`(user_id, id)` に一意制約を持ちます。`is_current = TRUE` の端末は利用者ごとに最大1台です。

**未決:** 端末IDの意味・生成方法と、ログアウト済み端末情報の保持期間。
