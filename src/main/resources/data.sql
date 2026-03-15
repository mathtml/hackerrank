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

    ('77777777-7777-7777-7777-777777777777', 'Memória interna', '128 GB', '33333333-3333-3333-3333-333333333333'),

    ('88888888-8888-8888-8888-888888888888', 'Memória RAM', '6 GB', '33333333-3333-3333-3333-333333333333'),

    ('99999999-9999-9999-9999-999999999999', 'Câmera traseira', '48 MP', '33333333-3333-3333-3333-333333333333'),

    ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'Câmera frontal', '12 MP', '33333333-3333-3333-3333-333333333333'),

    ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'NFC', 'Sim', '33333333-3333-3333-3333-333333333333'),

    ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'Sistema operacional', 'iOS 17', '33333333-3333-3333-3333-333333333333'),

    ('dddddddd-dddd-dddd-dddd-dddddddddddd', 'Rede', '5G', '33333333-3333-3333-3333-333333333333'),

    ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'Conector', 'USB-C', '33333333-3333-3333-3333-333333333333'),

    ('ffffffff-ffff-ffff-ffff-ffffffffffff', 'Reconhecimento', 'Face ID', '33333333-3333-3333-3333-333333333333');

-- 1. Nova Categoria (se necessário, caso não queira usar a de 'Games' anterior)
INSERT INTO tbl_categories (id, name)
VALUES ('e1e1e1e1-e1e1-e1e1-e1e1-e1e1e1e1e1e1', 'Consoles Portáteis');

-- 2. Produto: Nintendo Switch OLED
INSERT INTO tbl_products (
    id, name, subtitle, description, price, currency, condition_type,
    available_quantity, sold_quantity, status, category_id, seller_id, created_at, updated_at
) VALUES (
             'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2',
             'Nintendo Switch OLED',
             '64GB White Joy-Con',
             'Console híbrido com tela OLED de 7 polegadas',
             2200.00,
             'BRL',
             'NEW',
             20,
             8,
             'ACTIVE',
             'e1e1e1e1-e1e1-e1e1-e1e1-e1e1e1e1e1e1', -- Categoria Portáteis
             '22222222-2222-2222-2222-222222222222', -- Usando o vendedor Tech Store
             CURRENT_TIMESTAMP,
             CURRENT_TIMESTAMP
         );

-- 3. Imagem do Produto
INSERT INTO tbl_product_images (id, image_url, product_id)
VALUES (
           '31313131-3131-3131-3131-313131313131',
           'https://http2.mlstatic.com/D_NQ_NP_608130-MLA48007584100_102021-O.webp',
           'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'
       );

-- 4. Características (Features)
INSERT INTO tbl_product_features (id, name, vl_value, product_id)
VALUES
    ('41414141-4141-4141-4141-414141414141', 'Tipo de tela', 'OLED 7"', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'),
    ('51515151-5151-5151-5151-515151515151', 'Armazenamento', '64 GB', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2'),
    ('61616161-6161-6161-6161-616161616161', 'Modos de jogo', 'TV, Semi-portátil, Portátil', 'f2f2f2f2-f2f2-f2f2-f2f2-f2f2f2f2f2f2');

-- 1. CATEGORIAS (Hexadecimal válido: A-F, 0-9)
INSERT INTO tbl_categories (id, name) VALUES
                                          ('a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a1a1', 'Games'),
                                          ('b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b2b2', 'Informática'),
                                          ('c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c3c3', 'Wearables'),
                                          ('d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d4d4', 'Áudio');

-- 2. PRODUTOS (IDs corrigidos para Hexadecimal)
INSERT INTO tbl_products (id, name, subtitle, description, price, currency, condition_type, available_quantity, sold_quantity, status, category_id, seller_id, created_at, updated_at) VALUES
-- Item 1: PS5
('10000000-0000-0000-0000-000000000001', 'PlayStation 5', '825GB Digital', 'Console Sony última geração', 3999.00, 'BRL', 'NEW', 15, 5, 'ACTIVE', 'a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a1a1', '22222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
-- Item 2: MacBook Air
('10000000-0000-0000-0000-000000000002', 'MacBook Air M2', '8GB 256GB SSD', 'Notebook Apple ultra fino', 7200.00, 'BRL', 'NEW', 8, 2, 'ACTIVE', 'b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b2b2', '22222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
-- Item 3: Apple Watch S9
('10000000-0000-0000-0000-000000000003', 'Apple Watch S9', '45mm Midnight', 'Relógio inteligente GPS', 3100.00, 'BRL', 'NEW', 12, 4, 'ACTIVE', 'c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c3c3', '22222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
-- Item 4: iPad Air
('10000000-0000-0000-0000-000000000004', 'iPad Air 5', '64GB Wi-Fi Blue', 'Tablet com chip M1', 4500.00, 'BRL', 'NEW', 10, 3, 'ACTIVE', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
-- Item 5: AirPods Pro
('10000000-0000-0000-0000-000000000005', 'AirPods Pro 2', 'MagSafe USB-C', 'Fones de ouvido com cancelamento de ruído', 1800.00, 'BRL', 'NEW', 25, 10, 'ACTIVE', 'd4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d4d4', '22222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- 3. IMAGENS
INSERT INTO tbl_product_images (id, image_url, product_id) VALUES
                                                               ('f0f0f0f0-0000-0000-0000-000000000001', 'https://http2.mlstatic.com/D_NQ_NP_2X_727482-MLA99962144409_112025-F.webp', '10000000-0000-0000-0000-000000000001'),
                                                               ('f0f0f0f0-0000-0000-0000-000000000002', 'https://http2.mlstatic.com/D_NQ_NP_2X_714016-MLA106847830028_022026-F.webp', '10000000-0000-0000-0000-000000000002'),
                                                               ('f0f0f0f0-0000-0000-0000-000000000003', 'https://http2.mlstatic.com/D_NQ_NP_2X_972666-MLA99373702760_112025-F.webp', '10000000-0000-0000-0000-000000000003'),
                                                               ('f0f0f0f0-0000-0000-0000-000000000004', 'https://http2.mlstatic.com/D_NQ_NP_2X_911033-MLA96129805001_102025-F.webp', '10000000-0000-0000-0000-000000000004'),
                                                               ('f0f0f0f0-0000-0000-0000-000000000005', 'https://http2.mlstatic.com/D_NQ_NP_2X_983699-MLA96154876825_102025-F.webp', '10000000-0000-0000-0000-000000000005');

-- 4. CARACTERÍSTICAS
INSERT INTO tbl_product_features (id, name, vl_value, product_id) VALUES
                                                                      ('e0e0e0e0-0000-0000-0000-000000000001', 'Processador', 'Custom Zen 2', '10000000-0000-0000-0000-000000000001'),
                                                                      ('e0e0e0e0-0000-0000-0000-000000000002', 'Memória RAM', '8 GB', '10000000-0000-0000-0000-000000000002'),
                                                                      ('e0e0e0e0-0000-0000-0000-000000000003', 'Resistência à água', '50 metros', '10000000-0000-0000-0000-000000000003'),
                                                                      ('e0e0e0e0-0000-0000-0000-000000000004', 'Tela', 'Liquid Retina 10.9"', '10000000-0000-0000-0000-000000000004'),
                                                                      ('e0e0e0e0-0000-0000-0000-000000000005', 'Conexão', 'Bluetooth 5.3', '10000000-0000-0000-0000-000000000005');