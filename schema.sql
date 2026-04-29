-- Enable pgvector extension (needed for Phase 3)
CREATE EXTENSION IF NOT EXISTS vector;

-- ─────────────────────────────────────────
-- TABLE 1: guests
-- One row per unique guest across both properties
-- ─────────────────────────────────────────
CREATE TABLE guests (
    guest_id          SERIAL PRIMARY KEY,
    first_name        TEXT NOT NULL,
    last_name         TEXT,
    email             TEXT UNIQUE,
    phone             TEXT,
    date_of_birth     DATE,
    nationality       TEXT,                    -- ISO 3166-1 country code e.g. 'CO', 'US'
    preferred_language TEXT,                   -- ISO 639-1 e.g. 'es', 'en', 'pt'
    city_of_residence TEXT,
    country_of_residence TEXT,
    created_at        TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────
-- TABLE 2: stays
-- One row per stay, linked to guest and property
-- ─────────────────────────────────────────
CREATE TABLE stays (
    stay_id           SERIAL PRIMARY KEY,
    guest_id          INT REFERENCES guests(guest_id),
    property          TEXT NOT NULL CHECK (property IN ('federman_park', 'harrington_63')),
    reservation_id    TEXT,                    -- PMS reference, populated after PMS onboarding
    room_type         TEXT,                    -- single, twin, double, triple, quadruple
    check_in_date     DATE,
    check_out_date    DATE,
    booking_channel   TEXT CHECK (booking_channel IN (
                          'direct', 'booking_com', 'expedia', 'priceline', 'walk_in',
                          'travel_agent', 'other'
                      )),
    created_at        TIMESTAMPTZ DEFAULT NOW()
);

-- ─────────────────────────────────────────
-- TABLE 3: pre_arrival_responses
-- One row per stay's form submission
-- ─────────────────────────────────────────
CREATE TABLE pre_arrival_responses (
    response_id       SERIAL PRIMARY KEY,
    stay_id           INT REFERENCES stays(stay_id),
    purpose_of_travel TEXT CHECK (purpose_of_travel IN (
                          'leisure', 'business', 'medical', 'visiting_family',
                          'celebration', 'event', 'other'
                      )),
    celebration_type  TEXT CHECK (celebration_type IN (
                          'birthday', 'anniversary', 'honeymoon',
                          'graduation', 'other'
                      )),                      -- nullable, only if purpose = celebration
    event_type        TEXT CHECK (event_type IN (
                          'concert', 'sports', 'wedding',
                          'seminar', 'other'
                      )),                      -- nullable, only if purpose = event
    sport_type TEXT CHECK (sport_type IN (
                          'futbol', 'ciclismo', 'baloncesto', 'boxeo', 'acuaticos', 'voleibol', 'other'
                      )),                      -- nullable, only if event_type = sports
    group_type        TEXT CHECK (group_type IN (
                          'solo', 'couple', 'family', 'friends', 'business_group'
                      )),
    how_heard         TEXT CHECK (how_heard IN (
                          'ota', 'booking_com', 'expedia', 'direct', 'google', 
                          'instagram', 'word_of_mouth', 'repeat_guest', 
                          'travel_agent', 'other'
                      )),
    special_requests  TEXT,                    -- free text
    submitted_at      TIMESTAMPTZ DEFAULT NOW(),
    submitted_language TEXT
);

-- ─────────────────────────────────────────
-- INDEXES
-- Speed up the most common lookups
-- ─────────────────────────────────────────
CREATE INDEX idx_stays_guest_id ON stays(guest_id);
CREATE INDEX idx_stays_property ON stays(property);
CREATE INDEX idx_stays_check_in ON stays(check_in_date);
CREATE INDEX idx_pre_arrival_stay_id ON pre_arrival_responses(stay_id);
CREATE INDEX idx_guests_nationality ON guests(nationality);
CREATE INDEX idx_guests_country_of_residence ON guests(country_of_residence);