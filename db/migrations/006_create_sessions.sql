-- 006_create_sessions.sql
-- TODO (Part 2): write the CREATE TABLE for sessions. The columns are listed in the lab sheet.
CREATE TABLE sessions (
  id         TEXT PRIMARY KEY,
  user_id    INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  expires_at TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
