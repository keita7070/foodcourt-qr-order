-- +goose Up
CREATE TABLE orders (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    store_id        uuid NOT NULL REFERENCES stores (id),
    business_date   date NOT NULL,
    order_number    integer NOT NULL CHECK (order_number > 0),
    status          text NOT NULL CHECK (status IN (
        'pending_payment',
        'pending_acceptance',
        'accepted',
        'cooking',
        'ready',
        'completed',
        'canceled',
        'expired'
    )),
    payment_method  text NOT NULL CHECK (payment_method IN (
        'online',
        'in_store'
    )),
    total_amount    integer NOT NULL CHECK (total_amount >= 0),
    push_subscription jsonb,
    cancel_reason   text,
    submitted_at    timestamptz,
    accepted_at     timestamptz,
    ready_at        timestamptz,
    completed_at    timestamptz,
    created_at      timestamptz NOT NULL DEFAULT now(),
    UNIQUE (store_id, business_date, order_number)
);

CREATE TABLE order_items (
    id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id        uuid NOT NULL REFERENCES orders (id),
    menu_item_id    uuid NOT NULL REFERENCES menu_items (id),
    name            text NOT NULL,
    unit_price      integer NOT NULL CHECK (unit_price >= 0),
    quantity        integer NOT NULL CHECK (quantity > 0)
);

-- +goose Down
DROP TABLE order_items;
DROP TABLE orders;