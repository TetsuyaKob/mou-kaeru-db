# `in_app_notifications` — アプリ内通知

Flywayマイグレーション: [`V7__create_in_app_notifications.sql`](../../src/main/resources/db/migration/V7__create_in_app_notifications.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `id` | UUID | 不可 | 主キー | 通知ID |
| `user_id` | UUID | 不可 | `users.id` への外部キー | 所有者 |
| `notification_type` | TEXT | 不可 | なし | 通知種類 |
| `importance` | TEXT | 不可 | なし | 重要度 |
| `content` | JSONB | 不可 | 空のJSONオブジェクト | 通知表示データ。帰宅連絡本文・位置情報・到着予定は格納禁止 |
| `read_at` | TIMESTAMPTZ | 可 | なし | 既読日時。NULLは未読 |
| `created_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 作成日時 |
| `expires_at` | TIMESTAMPTZ | 不可 | 作成時刻から30日後 | 削除対象日時 |

利用者別の新しい順の一覧取得と期限削除向けのインデックスがあります。期限切れデータの削除はAPI側で行います。

**暫定判断:** 表示データをJSONBで保持します。**未決:** 通知種類・重要度の許容値とJSONBの項目構造。
