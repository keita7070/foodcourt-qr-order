-- +goose Up
CREATE TABLE stores (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    facility_id     uuid NOT NULL REFERENCES facilities (id),
    name            text NOT NULL,
    is_supported    boolean NOT NULL DEFAULT false,
    is_accepting    boolean NOT NULL DEFAULT false,
    order_limit     integer CHECK (order_limit > 0),
    allow_online    boolean NOT NULL DEFAULT false,
    allow_in_store  boolean NOT NULL DEFAULT false,
    accept_timeout_minutes integer NOT NULL DEFAULT 10 CHECK (accept_timeout_minutes > 0),
    pickup_timeout_minutes integer NOT NULL DEFAULT 30 CHECK (pickup_timeout_minutes > 0),
    created_at      timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE menu_items (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id        uuid NOT NULL REFERENCES stores (id),
    name            text NOT NULL,
    price           integer NOT NULL CHECK (price >= 0),
    image_url       text,
    is_active       boolean NOT NULL DEFAULT true,
    is_sold_out     boolean NOT NULL DEFAULT false,
    allergens_registered boolean NOT NULL DEFAULT false,
    allergens       text[] NOT NULL DEFAULT '{}',
    created_at      timestamptz NOT NULL DEFAULT now(),
    CHECK (allergens_registered OR allergens = '{}')
);

-- +goose Down
DROP TABLE menu_items;
DROP TABLE stores;