-- fork (HESSO-DLS): the instrument logbook alert used notification category 100 before upstream 6.1
-- took 100 for WebhookDisabled. Move logbook alerts (they carry an entry_id, webhook ones a url) to 1100.
-- Runs on every "bin/console db:update": must stay idempotent.
UPDATE notifications SET category = 1100
WHERE category = 100 AND JSON_EXTRACT(body, "$.entry_id") IS NOT NULL;
