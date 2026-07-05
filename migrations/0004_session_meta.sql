-- Session-wide and own-car-cockpit telemetry that the collector already sends (session flags,
-- time/laps remaining, track info) or will send once the collector adds fuel/gauge scalars.
-- One row per subsession, upserted on every ingest.
CREATE TABLE IF NOT EXISTS session_meta (
  subsession_id TEXT PRIMARY KEY,
  session_flags INTEGER,
  session_time_remain REAL,
  session_laps_remain INTEGER,
  race_laps INTEGER,
  track_name TEXT,
  track_config TEXT,
  fuel_level REAL,
  rpm REAL,
  speed REAL,
  gear INTEGER,
  traction_control REAL,
  updated_at TEXT NOT NULL
);
