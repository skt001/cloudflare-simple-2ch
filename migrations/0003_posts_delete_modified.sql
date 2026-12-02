CREATE TRIGGER posts_after_delete AFTER DELETE ON posts
BEGIN
  UPDATE thread
  SET modified_at = CAST(strftime('%s', 'now') AS INTEGER) * 1000
                    + CAST(substr(strftime('%f', 'now'), 4) AS INTEGER)
  WHERE id = 1;
END;
