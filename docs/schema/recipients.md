# `recipients` — 通知先

Flywayマイグレーション: [`V4__create_recipients.sql`](../../src/main/resources/db/migration/V4__create_recipients.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | 通知先関係ID |
| `user_id` | UUID | 不可 | `users.id` への外部キー | 登録した利用者 |
| `line_user_id` | TEXT | 不可 | 利用者内で一意 | LINE通知先の識別子 |
| `status` | TEXT | 不可 | `'active'` | 通知先の状態 |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 登録日時 |
| `updated_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 更新日時。更新時の変更はAPI側で行う |

`(user_id, id)` に一意制約を持ち、デフォルト通知先から所有者も含めて参照できます。同じLINE通知先は異なる利用者がそれぞれ登録できます。

**暫定判断:** 状態は文字列で保持します。**未決:** 状態値の一覧、削除と無効化の区別、再有効化の扱い。
