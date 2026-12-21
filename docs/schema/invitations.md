# `invitations` — 招待

Flywayマイグレーション: [`V5__create_invitations.sql`](../../src/main/resources/db/migration/V5__create_invitations.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | 招待ID |
| `user_id` | UUID | 不可 | `users.id` への外部キー | 発行者 |
| `token_hash` | TEXT | 不可 | 一意 | 招待トークンのハッシュ |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 発行日時 |
| `expires_at` | TIMESTAMPTZ | 不可 | 作成時刻から24時間後 | 有効期限 |
| `accepted_at` | TIMESTAMPTZ | 可 | なし | 受理日時 |
| `accepted_by_line_user_id` | TEXT | 可 | なし | 受理したLINE主体 |

`(user_id, expires_at)` に検索インデックスがあります。受理時の一度限りの競合制御はAPI側でも原子的に実装する必要があります。

**未決:** 招待の対象者制約と、招待受理・LINE followイベントの競合処理。
