INSERT INTO tbl_categories (id, name)
VALUES ('11111111-1111-1111-1111-111111111111', 'Electronics');

INSERT INTO tbl_sellers (id, name, email, reputation_score)
VALUES ('22222222-2222-2222-2222-222222222222', 'Tech Store', 'tech@store.com', 4.8);

INSERT INTO tbl_products (
    id,
    name,
    subtitle,
    description,
    price,
    currency,
    condition_type,
    available_quantity,
    sold_quantity,
    status,
    category_id,
    seller_id,
    created_at,
    updated_at
) VALUES (
             '33333333-3333-3333-3333-333333333333',
             'iPhone 15',
             '128GB Black',
             'Apple smartphone',
             5200.00,
             'BRL',
             'NEW',
             10,
             2,
             'ACTIVE',
             '11111111-1111-1111-1111-111111111111',
             '22222222-2222-2222-2222-222222222222',
             '2026-03-15T12:31:11.703023',
             '2026-03-15T12:31:11.703023'
         );

INSERT INTO tbl_product_images (id, image_url, product_id)
VALUES (
           '44444444-4444-4444-4444-444444444444',
           'https://http2.mlstatic.com/D_NQ_NP_680991-MLA95497804976_102025-O.webp',
           '33333333-3333-3333-3333-333333333333'
       );

INSERT INTO tbl_product_images (id, image_url, product_id)
VALUES (
           '55555555-5555-5555-5555-555555555555',
           'https://http2.mlstatic.com/D_NQ_NP_2X_703406-MLA95937436407_102025-F.webp',
           '33333333-3333-3333-3333-333333333333'
       );

INSERT INTO tbl_product_features (id, name, vl_value, product_id)
VALUES
    ('66666666-6666-6666-6666-666666666666', 'Tamanho da tela', '6.1', '33333333-3333-3333-3333-333333333333'),
    ('77777777-7777-7777-7777-777777777777', 'Memoria interna', '128 GB', '33333333-3333-3333-3333-333333333333'),
    ('88888888-8888-8888-8888-888888888888', 'Memoria RAM', '6 GB', '33333333-3333-3333-3333-333333333333'),
    ('99999999-9999-9999-9999-999999999999', 'Camera traseira', '48 MP', '33333333-3333-3333-3333-333333333333'),
    ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'Camera frontal', '12 MP', '33333333-3333-3333-3333-333333333333'),
    ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'NFC', 'Sim', '33333333-3333-3333-3333-333333333333'),
    ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'Sistema operacional', 'iOS 17', '33333333-3333-3333-3333-333333333333'),
    ('dddddddd-dddd-dddd-dddd-dddddddddddd', 'Rede', '5G', '33333333-3333-3333-3333-333333333333'),
    ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'Conector', 'USB-C', '33333333-3333-3333-3333-333333333333'),
    ('ffffffff-ffff-ffff-ffff-ffffffffffff', 'Reconhecimento', 'Face ID', '33333333-3333-3333-3333-333333333333');

INSERT INTO tbl_categories (id, name)
VALUES ('e1e1e1e1-e1e1-e1e1-e1e1-e1e1e1e1e1e1', 'Consoles Portateis');

INSERT INTO tbl_products (
    id, name, subtitle, description, price, currency, condition_type,
    available_quantity, sold_quantity, status, category_id, seller_id, created_at, updated_at
) VALUES (
             'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2',
             'Nintendo Switch OLED',
             '64GB White Joy-Con',
             'Console hibrido com tela OLED de 7 polegadas',
             2200.00,
             'BRL',
             'NEW',
             20,
             8,
             'ACTIVE',
             'e1e1e1e1-e1e1-e1e1-e1e1-e1e1e1e1e1e1',
             '22222222-2222-2222-2222-222222222222',
             CURRENT_TIMESTAMP,
             CURRENT_TIMESTAMP
         );

INSERT INTO tbl_product_images (id, image_url, product_id)
VALUES (
           '31313131-3131-3131-3131-313131313131',
           'https://http2.mlstatic.com/D_NQ_NP_608130-MLA48007584100_102021-O.webp',
           'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'
       );

INSERT INTO tbl_product_features (id, name, vl_value, product_id)
VALUES
    ('41414141-4141-4141-4141-414141414141', 'Tipo de tela', 'OLED 7"', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'),
    ('51515151-5151-5151-5151-515151515151', 'Armazenamento', '64 GB', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'),
    ('61616161-6161-6161-6161-616161616161', 'Modos de jogo', 'TV, Semi-portatil, Portatil', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2');

INSERT INTO tbl_categories (id, name) VALUES
                                          ('a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a1a1', 'Games'),
                                          ('b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b2b2', 'Informatica'),
                                          ('c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c3c3', 'Wearables'),
                                          ('d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d4d4', 'Audio');