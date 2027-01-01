-- +goose Up
CREATE TABLE payments (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id        uuid NOT NULL UNIQUE REFERENCES orders (id),
    provider_transaction_id text UNIQUE,
    amount          integer NOT NULL CHECK (amount >= 0),
    status          text NOT NULL CHECK (status IN (
        'pending',
        'succeeded',
        'failed',
        'refunded'
    )),
    refunded_at     timestamptz,
    created_at      timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE staff (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    facility_id     uuid NOT NULL REFERENCES facilities (id),
    store_id        uuid REFERENCES stores (id),
    role            text NOT NULL CHECK (role IN (
        'store',
        'admin'
    )),
    login_id        text NOT NULL UNIQUE,
    password_hash   text NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    CHECK (
        (role = 'store' AND store_id IS NOT NULL)
        OR (role = 'admin' AND store_id IS NULL)
    )
);

-- +goose Down
DROP TABLE staff;
DROP TABLE payments;