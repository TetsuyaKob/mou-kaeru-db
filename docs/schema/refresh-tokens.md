# `refresh_tokens` — Refresh Token

Flywayマイグレーション: [`V3__create_refresh_tokens.sql`](../../src/main/resources/db/migration/V3__create_refresh_tokens.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | Refresh TokenレコードID |
| `user_id` | UUID | 不可 | `devices(user_id, id)` への外部キー | 所有者 |
| `device_id` | UUID | 不可 | `devices(user_id, id)` への外部キー | 関連端末 |
| `token_hash` | TEXT | 不可 | 一意 | Refresh Tokenのハッシュ |
| `issued_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 発行日時 |
| `expires_at` | TIMESTAMPTZ | 不可 | なし | 有効期限 |
| `revoked_at` | TIMESTAMPTZ | 可 | なし | 失効日時 |
| `rotated_to_token_id` | UUID | 可 | 同一利用者・端末のトークンへの複合外部キー | ローテーション後のトークンID。自分自身は指定不可 |

トークンハッシュには一意制約があり、利用者・端末の組み合わせで検索するインデックスがあります。

**未決:** トークンの有効期間、失効済みレコードの保持期間、再利用検知後の処理。
