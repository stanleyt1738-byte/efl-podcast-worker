CREATE TABLE IF NOT EXISTS plans (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL DEFAULT 'Untitled Show Plan',
  episode_date TEXT DEFAULT '',
  content TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_plans_updated ON plans(updated_at);

CREATE TABLE IF NOT EXISTS season_plan (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  content TEXT DEFAULT '',
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);
INSERT OR IGNORE INTO season_plan (id, content) VALUES (1, '');

CREATE TABLE IF NOT EXISTS game_ideas (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  content TEXT DEFAULT '',
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);
INSERT OR IGNORE INTO game_ideas (id, content) VALUES (1, '');

CREATE TABLE IF NOT EXISTS headlines (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  league TEXT NOT NULL,
  title TEXT NOT NULL,
  url TEXT NOT NULL,
  fetched_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_headlines_league ON headlines(league);

CREATE TABLE IF NOT EXISTS standings (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  league TEXT NOT NULL,
  pos INTEGER NOT NULL,
  abbrev TEXT NOT NULL,
  club TEXT NOT NULL,
  pts TEXT NOT NULL,
  deductions TEXT DEFAULT '',
  note_desc TEXT DEFAULT '',
  note_color TEXT DEFAULT '',
  fetched_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_standings_league ON standings(league);
