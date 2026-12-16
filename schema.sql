CREATE TABLE IF NOT EXISTS users (
    user_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email text NOT NULL UNIQUE,
    password_hash text NOT NULL,
    role text NOT NULL CHECK (role IN ('producer','owner','collector','recycler','admin')),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS packs (
    pack_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serial_number text NOT NULL UNIQUE,
    producer_id integer NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    owner_id integer REFERENCES users(user_id) ON DELETE RESTRICT,
    current_state text NOT NULL DEFAULT 'issued'
    CHECK (current_state IN ('issued','sold','in_use','graded','booked','collected','received','settled')),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS events (
    event_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pack_id integer NOT NULL REFERENCES packs(pack_id) ON DELETE RESTRICT,
    actor_id integer NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    event_type text NOT NULL,
    from_state text,
    to_state text,
    details jsonb NOT NULL DEFAULT '{}'::jsonb,
    prev_hash text NOT NULL,
    hash text NOT NULL UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_events_pack_id ON events(pack_id);