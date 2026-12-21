# `users` — 利用者

Flywayマイグレーション: [`V1__create_users.sql`](../../src/main/resources/db/migration/V1__create_users.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | アプリ利用者ID |
| `line_subject` | TEXT | 不可 | 一意 | LINE Login主体の識別子 |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 作成日時 |
| `updated_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 更新日時。更新時の変更はAPI側で行う |

**暫定判断:** LINE Login主体は利用者ごとに1つとします。複数主体の紐付け可否はAPI仕様確定時に確認します。
