-- 開発用データ。実行するたびに全データを消して入れ直す
BEGIN;

TRUNCATE facilities CASCADE;

INSERT INTO facilities (id, name) VALUES
    ('11111111-1111-1111-1111-111111111111', 'サンプルモール');

INSERT INTO stores (id, facility_id, name, is_supported, is_accepting, allow_online, allow_in_store) VALUES
    ('22222222-2222-2222-2222-222222222221', '11111111-1111-1111-1111-111111111111', 'うどん処さくら', true, true, true, true),
    ('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', '8号ラーメン', false, false, false, false);

INSERT INTO menu_items (store_id, name, price, is_sold_out, allergens_registered, allergens) VALUES
    ('22222222-2222-2222-2222-222222222221', 'きつねうどん', 680, false,true, '{wheat,soybean}'),
    ('22222222-2222-2222-2222-222222222221', '天ぷらうどん', 700, true, true, '{wheat,soybean,shrimp}'),
    ('22222222-2222-2222-2222-222222222221', '日替わりうどん', 600, false, false, '{}'),
    ('22222222-2222-2222-2222-222222222222', '醤油ラーメン', 500, false,true, '{wheat,soybean}' );

COMMIT;