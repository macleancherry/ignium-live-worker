-- Fuel telemetry (FuelLevel/FuelLevelPct/FuelUsePerHour) - self-car-only IRSDK values, so
-- only ever populated on whichever row is the local player's own car for a given ingest
-- batch, NULL on every other driver's row. Confirmed iRacing's own Data API has no fuel
-- data anywhere (checked live: post-race lap_data carries no fuel field) - this is the
-- only real-telemetry source for it, to test alongside Garage 61 once that's connected.
ALTER TABLE live_timing ADD COLUMN fuel_level REAL;
ALTER TABLE live_timing ADD COLUMN fuel_level_pct REAL;
ALTER TABLE live_timing ADD COLUMN fuel_use_per_hour REAL;
