# `webhook_events` — Webhookイベント

Flywayマイグレーション: [`V8__create_webhook_events.sql`](../../src/main/resources/db/migration/V8__create_webhook_events.sql)

| カラム | 型 | NULL | 制約・既定値 | 説明 |
|---|---|---:|---|---|
| `event_id` | TEXT | 不可 | 主キー | LINE WebhookイベントID。重複排除に使用 |
| `received_at` | TIMESTAMPTZ | 不可 | `CURRENT_TIMESTAMP` | 受信日時 |
| `processed_at` | TIMESTAMPTZ | 可 | なし | 処理完了日時 |
| `expires_at` | TIMESTAMPTZ | 不可 | 受信時刻から30日後 | 削除対象日時 |

イベント本文は保存しません。期限切れのイベントIDはAPI側で削除します。

**未決:** 処理失敗状態・再実行方法・処理状態の定義。
