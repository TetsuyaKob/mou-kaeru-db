# `default_recipients` — デフォルト通知先

Flywayマイグレーション: [`V6__create_default_recipients.sql`](../../src/main/resources/db/migration/V6__create_default_recipients.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `user_id` | UUID | 不可 | 主キーの一部。`recipients(user_id, id)` への外部キー | 利用者 |
| `recipient_id` | UUID | 不可 | 主キーの一部。`recipients(user_id, id)` への外部キー | デフォルト通知先 |
| `position` | INTEGER | 不可 | 利用者内で一意。0以上 | 表示・送信順 |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 登録日時 |

同じ通知先の重複登録と、同一利用者内での順位の重複を禁止します。

**暫定判断:** 順位を0始まりとします。**未決:** 空のデフォルト一覧を許容するか。
