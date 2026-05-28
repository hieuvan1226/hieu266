-- =============================================================
-- Happy Kitchen - Seed data (demo)
-- Cháº¡y sau khi Ä‘Ã£ cháº¡y schema.sql
-- =============================================================
USE happy_kitchen;

-- ----- Danh má»¥c -----
INSERT INTO categories (slug, name, display_order) VALUES
  ('bep-dien-tu', 'Báº¿p Ä‘iá»‡n tá»«',   1),
  ('may-hut-mui', 'MÃ¡y hÃºt mÃ¹i',   2),
  ('may-rua-bat', 'MÃ¡y rá»­a bÃ¡t',   3),
  ('chau-voi',    'Cháº­u - vÃ²i',    4),
  ('may-loc-nuoc','MÃ¡y lá»c nÆ°á»›c',  5),
  ('bo-noi',      'Bá»™ ná»“i',        6);

-- ----- ThÆ°Æ¡ng hiá»‡u -----
INSERT INTO brands (name, origin) VALUES
  ('GrandX',        'Malaysia'),
  ('Faster',        'Viá»‡t Nam'),
  ('CZ',            'Trung Quá»‘c'),
  ('Tari',          'Viá»‡t Nam'),
  ('Kocher',        'Äá»©c'),
  ('Happy Kitchen', 'Viá»‡t Nam'),
  ('Ionic',         'HÃ n Quá»‘c'),
  ('Quartz',        'Ã'),
  ('Compact',       'Nháº­t Báº£n'),
  ('Stream',        'Äá»©c'),
  ('Smart',         'HÃ n Quá»‘c');

-- ----- Sáº£n pháº©m -----
INSERT INTO products
  (id, sku, name, category_id, brand_id, description, status,
   old_price, price, sale_percent, main_image, is_featured, stock)
VALUES
  ('gx-ip869xpro','IP869XPro','Báº¿p tá»« Ä‘Ã´i GrandX GX IP869X Pro',
   (SELECT id FROM categories WHERE slug='bep-dien-tu'),
   (SELECT id FROM brands     WHERE name='GrandX'),
   'Báº¿p tá»« Ä‘Ã´i GrandX GX IP869X Pro máº·t kÃ­nh Schott Ceran nháº­p kháº©u Äá»©c, cÃ´ng suáº¥t 4.000W vá»›i 9 má»©c nhiá»‡t vÃ  chá»©c nÄƒng Booster Ä‘un sÃ´i 2 lÃ­t nÆ°á»›c chá»‰ trong 3 phÃºt. Cáº£m á»©ng trÆ°á»£t nháº¡y bÃ©n, tá»± Ä‘á»™ng nháº­n diá»‡n Ä‘Ã¡y ná»“i, khÃ³a an toÃ n tráº» em vÃ  háº¹n giá» tá»›i 99 phÃºt giÃºp báº¡n yÃªn tÃ¢m khi náº¥u nÆ°á»›ng.',
   'CÃ²n hÃ ng - Giao trong 24h', 20580000, 8900000, 57, 'images/products/bep-grandx-1.svg', 1, 25),

  ('faster-fs-35ai','FS35AI','MÃ¡y hÃºt mÃ¹i Faster FS 35AI Auto Clean',
   (SELECT id FROM categories WHERE slug='may-hut-mui'),
   (SELECT id FROM brands     WHERE name='Faster'),
   'MÃ¡y hÃºt mÃ¹i Faster FS 35AI á»©ng dá»¥ng cÃ´ng nghá»‡ Auto Clean - chá»‰ má»™t cháº¡m, mÃ¡y tá»± lÃ m sáº¡ch lÆ°á»›i lá»c má»¡ trong 35 phÃºt. LÆ°u lÆ°á»£ng hÃºt 1.000 mÂ³/h, Ä‘á»™ á»“n dÆ°á»›i 55dB cÃ¹ng Ä‘Ã¨n LED tÃ­ch há»£p giÃºp cÄƒn báº¿p luÃ´n sáº¡ch vÃ  sÃ¡ng.',
   'CÃ²n hÃ ng', 12450000, 7200000, 42, 'images/products/hut-mui-faster-1.svg', 1, 30),

  ('cz-dws128c16i','DWS128C16I','MÃ¡y rá»­a bÃ¡t Ä‘á»™c láº­p CZ DWS128C16I',
   (SELECT id FROM categories WHERE slug='may-rua-bat'),
   (SELECT id FROM brands     WHERE name='CZ'),
   'MÃ¡y rá»­a bÃ¡t CZ DWS128C16I sá»©c chá»©a 14 bá»™ chÃ©n dÄ©a vá»›i 8 chÆ°Æ¡ng trÃ¬nh rá»­a: ECO, Auto, Quick, Heavy, Glass, Baby... Cáº£m biáº¿n Ä‘á»™ báº©n AI tá»± Ä‘iá»u chá»‰nh lÆ°á»£ng nÆ°á»›c vÃ  thá»i gian, cÃ´ng nghá»‡ sáº¥y Ä‘á»‘i lÆ°u giá»¯ bÃ¡t Ä‘Ä©a khÃ´ rÃ¡o vÃ  diá»‡t khuáº©n á»Ÿ 70Â°C.',
   'CÃ²n hÃ ng', 29980000, 13300000, 56, 'images/products/rua-bat-cz-1.svg', 1, 12),

  ('tari-smart-780','SMART780','Cháº­u rá»­a bÃ¡t Tari Smart 780 - Inox SUS304',
   (SELECT id FROM categories WHERE slug='chau-voi'),
   (SELECT id FROM brands     WHERE name='Tari'),
   'Cháº­u rá»­a bÃ¡t Tari Smart 780 cháº¿ tÃ¡c tá»« inox SUS304 dÃ y 1.2mm, vÃ¢n nhÃ¡m chá»‘ng xÆ°á»›c vÃ  chá»‘ng á»“n nhá» lá»›p cao su giáº£m cháº¥n á»Ÿ máº·t dÆ°á»›i. Thiáº¿t káº¿ 2 há»™c Ä‘á»‘i xá»©ng rá»™ng rÃ£i cÃ¹ng giá» thoÃ¡t nÆ°á»›c Ä‘a nÄƒng giÃºp rá»­a bÃ¡t nhanh vÃ  sáº¡ch hÆ¡n.',
   'CÃ²n hÃ ng', 8770000, 5260000, 40, 'images/products/chau-tari-1.svg', 1, 40),

  ('kocher-luvia-premium-70','LUVIA70','MÃ¡y hÃºt mÃ¹i Kocher Luvia Premium 70cm',
   (SELECT id FROM categories WHERE slug='may-hut-mui'),
   (SELECT id FROM brands     WHERE name='Kocher'),
   'Kocher Luvia Premium 70cm thiáº¿t káº¿ máº·t kÃ­nh cong sang trá»ng phÃ¹ há»£p cho cÄƒn báº¿p 70cm. LÆ°u lÆ°á»£ng hÃºt 850 mÂ³/h, 3 cáº¥p tá»‘c Ä‘á»™ Ä‘iá»u khiá»ƒn báº±ng nÃºt báº¥m cá»©ng cÃ¡p. Bá»™ lá»c má»¡ inox thÃ¡o rá»i dá»… vá»‡ sinh, Ä‘Ã¨n LED chiáº¿u sÃ¡ng dá»‹u máº¯t.',
   'CÃ²n hÃ ng', 15550000, 6500000, 58, 'images/products/hut-mui-kocher-1.svg', 0, 18),

  ('kocher-luvia-black-90','LUVIA90','MÃ¡y hÃºt mÃ¹i Kocher Luvia Black Matte 90cm',
   (SELECT id FROM categories WHERE slug='may-hut-mui'),
   (SELECT id FROM brands     WHERE name='Kocher'),
   'PhiÃªn báº£n Ä‘en má» 90cm vá»›i lá»›p sÆ¡n tÄ©nh Ä‘iá»‡n chá»‘ng bÃ¡m vÃ¢n tay, phÃ¹ há»£p cho khÃ´ng gian báº¿p hiá»‡n Ä‘áº¡i. Cáº£m biáº¿n mÃ¹i tá»± Ä‘á»™ng kÃ­ch hoáº¡t má»©c giÃ³ phÃ¹ há»£p khi phÃ¡t hiá»‡n khÃ³i dáº§u, giÃºp báº¡n ráº£nh tay hÆ¡n khi náº¥u.',
   'CÃ²n hÃ ng', 10050000, 5250000, 48, 'images/products/hut-mui-kocher-2.svg', 0, 22),

  ('bep-tu-3-vung','INV3V','Báº¿p tá»« 3 vÃ¹ng náº¥u Inverter Happy Kitchen',
   (SELECT id FROM categories WHERE slug='bep-dien-tu'),
   (SELECT id FROM brands     WHERE name='Happy Kitchen'),
   'Báº¿p tá»« 3 vÃ¹ng náº¥u Inverter Happy Kitchen vá»›i tá»•ng cÃ´ng suáº¥t 6.000W, vÃ¹ng náº¥u trung tÃ¢m Booster cho phÃ©p Ä‘un nhanh cÃ¡c ná»“i lá»›n. TÃ­ch há»£p 12 cháº¿ Ä‘á»™ náº¥u sáºµn (láº©u, chiÃªn, chÃ¡o...), khÃ³a tráº» em vÃ  9 cáº£m biáº¿n an toÃ n cáº£nh bÃ¡o ná»“i rá»—ng, quÃ¡ nhiá»‡t.',
   'CÃ²n hÃ ng', 14900000, 6900000, 54, 'images/products/bep-3vung-1.svg', 0, 20),

  ('may-loc-nuoc-ionic','IONICPRO','MÃ¡y lá»c nÆ°á»›c Ionic Pro 10 cáº¥p',
   (SELECT id FROM categories WHERE slug='may-loc-nuoc'),
   (SELECT id FROM brands     WHERE name='Ionic'),
   'MÃ¡y lá»c nÆ°á»›c Ionic Pro vá»›i 10 cáº¥p lá»c bao gá»“m lÃµi cation, anion, sediment, carbon hoáº¡t tÃ­nh vÃ  Ä‘áº·c biá»‡t lÃ  cá»¥m khoÃ¡ng Ä‘Ã¡ tá»± nhiÃªn HÃ n Quá»‘c. Sáº£n pháº©m khÃ´ng cáº§n Ä‘iá»‡n, khÃ´ng nÆ°á»›c tháº£i, lá»c trá»±c tiáº¿p ra nÆ°á»›c uá»‘ng bá»• sung khoÃ¡ng tá»‘t cho sá»©c khá»e.',
   'CÃ²n hÃ ng', 10990000, 4980000, 55, 'images/products/loc-nuoc-ionic-1.svg', 0, 35),

  ('bo-noi-quartz','QN5','Bá»™ ná»“i inox 5 mÃ³n Quartz Premium',
   (SELECT id FROM categories WHERE slug='bo-noi'),
   (SELECT id FROM brands     WHERE name='Quartz'),
   'Bá»™ ná»“i inox 5 mÃ³n Quartz Premium cháº¿ tÃ¡c tá»« inox 304 cao cáº¥p, Ä‘Ã¡y tá»« 3 lá»›p giÃºp truyá»n nhiá»‡t nhanh vÃ  tiáº¿t kiá»‡m Ä‘iá»‡n. Tay cáº§m bakelite cÃ¡ch nhiá»‡t, náº¯p kÃ­nh cÆ°á»ng lá»±c cÃ³ lá»— thoÃ¡t hÆ¡i - sá»­ dá»¥ng Ä‘Æ°á»£c cho má»i loáº¡i báº¿p ká»ƒ cáº£ báº¿p tá»«.',
   'CÃ²n hÃ ng', 6990000, 2990000, 57, 'images/products/bo-noi-quartz-1.svg', 0, 50),

  ('may-rua-bat-compact','CB6','MÃ¡y rá»­a bÃ¡t Compact 6 bá»™ Ä‘á»ƒ bÃ n',
   (SELECT id FROM categories WHERE slug='may-rua-bat'),
   (SELECT id FROM brands     WHERE name='Compact'),
   'MÃ¡y rá»­a bÃ¡t Compact 6 bá»™ thiáº¿t káº¿ Ä‘á»ƒ bÃ n nhá» gá»n, chá»‰ chiáº¿m 0.25 mÂ² nhÆ°ng cÃ³ sá»©c chá»©a 6 bá»™ chÃ©n dÄ©a. 6 chÆ°Æ¡ng trÃ¬nh rá»­a: Eco, Quick, Glass, Baby, Heavy, Auto - phÃ¹ há»£p gia Ä‘Ã¬nh 2-4 ngÆ°á»i. Chá»‰ tá»‘n 6 lÃ­t nÆ°á»›c cho má»—i chu trÃ¬nh.',
   'CÃ²n hÃ ng', 15900000, 7790000, 51, 'images/products/rua-bat-compact-1.svg', 0, 14),

  ('chau-voi-stream','STREAMPRO','Cháº­u vÃ²i rÃºt dÃ¢y Stream Pro chÃ¢u Ã‚u',
   (SELECT id FROM categories WHERE slug='chau-voi'),
   (SELECT id FROM brands     WHERE name='Stream'),
   'Bá»™ cháº­u vÃ²i Stream Pro thiáº¿t káº¿ kiá»ƒu chÃ¢u Ã‚u, vÃ²i rÃºt dÃ¢y 2 cháº¿ Ä‘á»™ tia: tia tháº³ng vÃ  tia phun sÆ°Æ¡ng. ThÃ¢n vÃ²i Ä‘á»“ng thau máº¡ chrome cao cáº¥p, kháº£ nÄƒng chá»‘ng gá»‰ vÃ  bÃ¡m báº©n vÆ°á»£t trá»™i. Äi kÃ¨m cháº­u inox SUS304 vÃ¢n nhÃ¡m.',
   'CÃ²n hÃ ng', 12500000, 5900000, 53, 'images/products/chau-stream-1.svg', 0, 28),

  ('may-hut-mui-smart','SMART90','MÃ¡y hÃºt mÃ¹i Smart 90cm cáº£m á»©ng touch',
   (SELECT id FROM categories WHERE slug='may-hut-mui'),
   (SELECT id FROM brands     WHERE name='Smart'),
   'MÃ¡y hÃºt mÃ¹i Smart 90cm thiáº¿t káº¿ kim cÆ°Æ¡ng sang trá»ng, báº£ng Ä‘iá»u khiá»ƒn cáº£m á»©ng touch hiá»‡n Ä‘áº¡i. LÆ°u lÆ°á»£ng hÃºt 950 mÂ³/h cÃ¹ng cháº¿ Ä‘á»™ Auto kÃ­ch hoáº¡t theo cáº£m biáº¿n mÃ¹i giÃºp cÄƒn báº¿p luÃ´n trong lÃ nh mÃ  khÃ´ng cáº§n báº¡n pháº£i thao tÃ¡c.',
   'CÃ²n hÃ ng', 13200000, 6500000, 51, 'images/products/hut-mui-smart-1.svg', 0, 20);

-- ----- áº¢nh phá»¥ (gallery) -----
INSERT INTO product_images (product_id, image_url, display_order) VALUES
  -- GrandX IP869X Pro
  ('gx-ip869xpro', 'images/products/bep-grandx-1.svg',   0),
  ('gx-ip869xpro', 'images/products/bep-grandx-2.svg',   1),
  ('gx-ip869xpro', 'images/products/thumb-tech.svg',     2),
  ('gx-ip869xpro', 'images/products/thumb-warranty.svg', 3),
  -- Faster FS 35AI
  ('faster-fs-35ai', 'images/products/hut-mui-faster-1.svg', 0),
  ('faster-fs-35ai', 'images/products/hut-mui-faster-2.svg', 1),
  ('faster-fs-35ai', 'images/products/thumb-install.svg',    2),
  -- CZ DWS128C16I
  ('cz-dws128c16i', 'images/products/rua-bat-cz-1.svg',    0),
  ('cz-dws128c16i', 'images/products/rua-bat-cz-2.svg',    1),
  ('cz-dws128c16i', 'images/products/thumb-warranty.svg',  2),
  -- Tari Smart 780
  ('tari-smart-780', 'images/products/chau-tari-1.svg',    0),
  ('tari-smart-780', 'images/products/chau-stream-1.svg',  1),
  ('tari-smart-780', 'images/products/thumb-install.svg',  2),
  -- Kocher Luvia 70
  ('kocher-luvia-premium-70', 'images/products/hut-mui-kocher-1.svg', 0),
  ('kocher-luvia-premium-70', 'images/products/hut-mui-kocher-2.svg', 1),
  ('kocher-luvia-premium-70', 'images/products/thumb-tech.svg',       2),
  -- Kocher Luvia 90
  ('kocher-luvia-black-90', 'images/products/hut-mui-kocher-2.svg', 0),
  ('kocher-luvia-black-90', 'images/products/hut-mui-kocher-1.svg', 1),
  ('kocher-luvia-black-90', 'images/products/thumb-warranty.svg',   2),
  -- Báº¿p 3 vÃ¹ng
  ('bep-tu-3-vung', 'images/products/bep-3vung-1.svg', 0),
  ('bep-tu-3-vung', 'images/products/bep-3vung-2.svg', 1),
  ('bep-tu-3-vung', 'images/products/thumb-tech.svg',  2),
  -- Ionic Pro
  ('may-loc-nuoc-ionic', 'images/products/loc-nuoc-ionic-1.svg', 0),
  ('may-loc-nuoc-ionic', 'images/products/thumb-warranty.svg',   1),
  ('may-loc-nuoc-ionic', 'images/products/thumb-install.svg',    2),
  -- Bá»™ ná»“i Quartz
  ('bo-noi-quartz', 'images/products/bo-noi-quartz-1.svg', 0),
  ('bo-noi-quartz', 'images/products/thumb-tech.svg',      1),
  -- Compact
  ('may-rua-bat-compact', 'images/products/rua-bat-compact-1.svg', 0),
  ('may-rua-bat-compact', 'images/products/rua-bat-cz-2.svg',      1),
  ('may-rua-bat-compact', 'images/products/thumb-warranty.svg',    2),
  -- Stream Pro
  ('chau-voi-stream', 'images/products/chau-stream-1.svg', 0),
  ('chau-voi-stream', 'images/products/chau-tari-1.svg',   1),
  ('chau-voi-stream', 'images/products/thumb-install.svg', 2),
  -- Smart 90
  ('may-hut-mui-smart', 'images/products/hut-mui-smart-1.svg',  0),
  ('may-hut-mui-smart', 'images/products/hut-mui-kocher-2.svg', 1),
  ('may-hut-mui-smart', 'images/products/thumb-tech.svg',       2);

-- ----- TÃ­nh nÄƒng ná»•i báº­t -----
INSERT INTO product_features (product_id, feature) VALUES
  ('gx-ip869xpro', 'Máº·t kÃ­nh Schott Ceran chá»‹u sá»‘c nhiá»‡t nháº­p kháº©u Äá»©c'),
  ('gx-ip869xpro', 'CÃ´ng nghá»‡ Inverter tiáº¿t kiá»‡m Ä‘iá»‡n Ä‘áº¿n 35%'),
  ('gx-ip869xpro', '9 má»©c nhiá»‡t + Booster Ä‘un nhanh'),
  ('gx-ip869xpro', 'Cáº£m á»©ng trÆ°á»£t thÃ´ng minh, khÃ³a an toÃ n tráº» em'),
  ('gx-ip869xpro', 'Háº¹n giá» tá»›i 99 phÃºt, tá»± ngáº¯t khi quÃ¡ nhiá»‡t'),

  ('faster-fs-35ai', 'Auto Clean: tá»± lÃ m sáº¡ch lÆ°á»›i lá»c trong 35 phÃºt'),
  ('faster-fs-35ai', 'LÆ°u lÆ°á»£ng hÃºt 1.000 mÂ³/h, hÃºt sáº¡ch khÃ³i dáº§u'),
  ('faster-fs-35ai', 'Äá»™ á»“n tháº¥p dÆ°á»›i 55dB'),
  ('faster-fs-35ai', 'ÄÃ¨n LED chiáº¿u sÃ¡ng vÃ¹ng náº¥u'),
  ('faster-fs-35ai', 'LÆ°á»›i lá»c inox 304 chá»‘ng gá»‰'),

  ('cz-dws128c16i', 'Sá»©c chá»©a 14 bá»™ chÃ©n dÄ©a - phÃ¹ há»£p gia Ä‘Ã¬nh lá»›n'),
  ('cz-dws128c16i', '8 chÆ°Æ¡ng trÃ¬nh rá»­a, cÃ³ cháº¿ Ä‘á»™ Baby diá»‡t khuáº©n'),
  ('cz-dws128c16i', 'Cáº£m biáº¿n Ä‘á»™ báº©n AI tá»± Ä‘iá»u chá»‰nh nÆ°á»›c vÃ  thá»i gian'),
  ('cz-dws128c16i', 'Sáº¥y Ä‘á»‘i lÆ°u nhiá»‡t 70Â°C, khÃ´ rÃ¡o vÃ  an toÃ n'),
  ('cz-dws128c16i', 'Tiáº¿t kiá»‡m nÆ°á»›c, chá»‰ 9.5 lÃ­t/chu trÃ¬nh'),

  ('tari-smart-780', 'Inox SUS304 dÃ y 1.2mm vÃ¢n nhÃ¡m chá»‘ng xÆ°á»›c'),
  ('tari-smart-780', 'Lá»›p cao su giáº£m á»“n dÆ°á»›i Ä‘Ã¡y cháº­u'),
  ('tari-smart-780', '2 há»™c Ä‘á»‘i xá»©ng rá»™ng, tiá»‡n rá»­a ná»“i lá»›n'),
  ('tari-smart-780', 'Giá» thoÃ¡t nÆ°á»›c Ä‘a nÄƒng Ä‘i kÃ¨m'),
  ('tari-smart-780', 'Kháº£ nÄƒng chá»‘ng gá»‰ vÆ°á»£t trá»™i'),

  ('kocher-luvia-premium-70', 'Máº·t kÃ­nh cong cÆ°á»ng lá»±c cao cáº¥p'),
  ('kocher-luvia-premium-70', 'LÆ°u lÆ°á»£ng hÃºt 850 mÂ³/h'),
  ('kocher-luvia-premium-70', '3 cáº¥p tá»‘c Ä‘á»™, váº­n hÃ nh Ãªm'),
  ('kocher-luvia-premium-70', 'ÄÃ¨n LED chiáº¿u sÃ¡ng vÃ¹ng náº¥u'),
  ('kocher-luvia-premium-70', 'LÆ°á»›i lá»c má»¡ inox thÃ¡o rá»i dá»… vá»‡ sinh'),

  ('kocher-luvia-black-90', 'SÆ¡n tÄ©nh Ä‘iá»‡n Ä‘en má» chá»‘ng bÃ¡m vÃ¢n tay'),
  ('kocher-luvia-black-90', 'Cáº£m biáº¿n mÃ¹i tá»± Ä‘á»™ng'),
  ('kocher-luvia-black-90', 'LÆ°u lÆ°á»£ng hÃºt 1.100 mÂ³/h'),
  ('kocher-luvia-black-90', 'Cáº£m á»©ng touch Ä‘iá»u khiá»ƒn nhanh'),
  ('kocher-luvia-black-90', 'ÄÃ¨n LED 3 mÃ u tÃ¹y chá»n'),

  ('bep-tu-3-vung', '3 vÃ¹ng náº¥u cáº£m á»©ng tá»« - vÃ¹ng giá»¯a Booster'),
  ('bep-tu-3-vung', 'Tá»•ng cÃ´ng suáº¥t 6.000W'),
  ('bep-tu-3-vung', '12 cháº¿ Ä‘á»™ náº¥u sáºµn cho ngÆ°á»i Viá»‡t'),
  ('bep-tu-3-vung', '9 cáº£m biáº¿n an toÃ n'),
  ('bep-tu-3-vung', 'Cáº£m á»©ng cong toÃ n máº·t kÃ­nh'),

  ('may-loc-nuoc-ionic', '10 cáº¥p lá»c loáº¡i bá» kim loáº¡i náº·ng, vi khuáº©n'),
  ('may-loc-nuoc-ionic', 'Bá»• sung khoÃ¡ng tá»± nhiÃªn cÃ³ lá»£i cho sá»©c khá»e'),
  ('may-loc-nuoc-ionic', 'KhÃ´ng cáº§n Ä‘iá»‡n, khÃ´ng nÆ°á»›c tháº£i'),
  ('may-loc-nuoc-ionic', 'LÆ°u lÆ°á»£ng 12 lÃ­t/giá»'),
  ('may-loc-nuoc-ionic', 'LÃµi lá»c thay tháº¿ dá»… dÃ ng'),

  ('bo-noi-quartz', 'Inox 304 chuáº©n thá»±c pháº©m'),
  ('bo-noi-quartz', 'ÄÃ¡y tá»« 3 lá»›p truyá»n nhiá»‡t nhanh'),
  ('bo-noi-quartz', 'DÃ¹ng Ä‘Æ°á»£c cho táº¥t cáº£ loáº¡i báº¿p'),
  ('bo-noi-quartz', 'Tay cáº§m bakelite cÃ¡ch nhiá»‡t'),
  ('bo-noi-quartz', 'Náº¯p kÃ­nh cÆ°á»ng lá»±c cÃ³ lá»— thoÃ¡t hÆ¡i'),

  ('may-rua-bat-compact', 'Compact Ä‘á»ƒ bÃ n, láº¯p Ä‘áº·t trong 15 phÃºt'),
  ('may-rua-bat-compact', 'Sá»©c chá»©a 6 bá»™ chÃ©n dÄ©a'),
  ('may-rua-bat-compact', '6 chÆ°Æ¡ng trÃ¬nh rá»­a thÃ´ng minh'),
  ('may-rua-bat-compact', 'Tiáº¿t kiá»‡m chá»‰ 6 lÃ­t nÆ°á»›c/chu trÃ¬nh'),
  ('may-rua-bat-compact', 'Sáº¥y thÃ´ng giÃ³ giá»¯ bÃ¡t khÃ´ rÃ¡o'),

  ('chau-voi-stream', 'VÃ²i rÃºt dÃ¢y dÃ i 60cm'),
  ('chau-voi-stream', '2 cháº¿ Ä‘á»™ tia: tháº³ng vÃ  sÆ°Æ¡ng'),
  ('chau-voi-stream', 'ThÃ¢n Ä‘á»“ng thau máº¡ chrome'),
  ('chau-voi-stream', 'Cháº­u inox SUS304 Ä‘i kÃ¨m'),
  ('chau-voi-stream', 'Kháº£ nÄƒng chá»‘ng vÃ´i hÃ³a'),

  ('may-hut-mui-smart', 'Cáº£m á»©ng touch sang trá»ng'),
  ('may-hut-mui-smart', 'Cáº£m biáº¿n mÃ¹i tá»± Ä‘á»™ng (Auto Mode)'),
  ('may-hut-mui-smart', 'LÆ°u lÆ°á»£ng hÃºt 950 mÂ³/h'),
  ('may-hut-mui-smart', 'ÄÃ¨n LED 3 mÃ u'),
  ('may-hut-mui-smart', 'Háº¹n giá» táº¯t thÃ´ng minh');

-- ----- ThÃ´ng sá»‘ ká»¹ thuáº­t -----
INSERT INTO product_specs (product_id, spec_key, spec_value) VALUES
  ('gx-ip869xpro', 'CÃ´ng suáº¥t tá»•ng', '4.000W (2x2.000W)'),
  ('gx-ip869xpro', 'Sá»‘ vÃ¹ng náº¥u',    '2 vÃ¹ng cáº£m á»©ng tá»«'),
  ('gx-ip869xpro', 'Má»©c nhiá»‡t',      '9 má»©c + Booster'),
  ('gx-ip869xpro', 'Háº¹n giá»',        '1 - 99 phÃºt'),
  ('gx-ip869xpro', 'Máº·t kÃ­nh',       'Schott Ceran (Äá»©c)'),
  ('gx-ip869xpro', 'KÃ­ch thÆ°á»›c',     '730 x 430 x 60 mm'),
  ('gx-ip869xpro', 'KhoÃ©t Ä‘Ã¡',       '680 x 380 mm'),
  ('gx-ip869xpro', 'Báº£o hÃ nh',       '24 thÃ¡ng chÃ­nh hÃ£ng'),

  ('faster-fs-35ai', 'LÆ°u lÆ°á»£ng hÃºt', '1.000 mÂ³/h'),
  ('faster-fs-35ai', 'Má»©c á»“n',        'â‰¤ 55 dB'),
  ('faster-fs-35ai', 'Tá»‘c Ä‘á»™ giÃ³',    '3 cáº¥p + Booster'),
  ('faster-fs-35ai', 'CÃ´ng suáº¥t',     '190W'),
  ('faster-fs-35ai', 'ÄÃ¨n chiáº¿u sÃ¡ng','LED 2 x 1.5W'),
  ('faster-fs-35ai', 'KÃ­ch thÆ°á»›c',    '900 x 500 x 410 mm'),
  ('faster-fs-35ai', 'Báº£o hÃ nh',      '24 thÃ¡ng'),

  ('cz-dws128c16i', 'Sá»©c chá»©a',           '14 bá»™ chÃ©n dÄ©a'),
  ('cz-dws128c16i', 'ChÆ°Æ¡ng trÃ¬nh rá»­a',   '8 chÆ°Æ¡ng trÃ¬nh'),
  ('cz-dws128c16i', 'Má»©c á»“n',             '44 dB'),
  ('cz-dws128c16i', 'LÆ°á»£ng nÆ°á»›c/chu trÃ¬nh','9.5 lÃ­t'),
  ('cz-dws128c16i', 'CÃ´ng suáº¥t',          '1950W'),
  ('cz-dws128c16i', 'KÃ­ch thÆ°á»›c',         '598 x 600 x 845 mm'),
  ('cz-dws128c16i', 'Cáº¥p nÄƒng lÆ°á»£ng',     'A+++'),
  ('cz-dws128c16i', 'Báº£o hÃ nh',           '24 thÃ¡ng'),

  ('tari-smart-780', 'Váº­t liá»‡u',  'Inox SUS304'),
  ('tari-smart-780', 'Äá»™ dÃ y',    '1.2 mm'),
  ('tari-smart-780', 'KÃ­ch thÆ°á»›c','780 x 460 x 220 mm'),
  ('tari-smart-780', 'KhoÃ©t Ä‘Ã¡',  '760 x 440 mm'),
  ('tari-smart-780', 'Sá»‘ há»™c',    '2 há»™c Ä‘á»‘i xá»©ng'),
  ('tari-smart-780', 'Phá»¥ kiá»‡n',  'Giá» thoÃ¡t nÆ°á»›c, á»‘ng xáº£'),
  ('tari-smart-780', 'Báº£o hÃ nh',  '60 thÃ¡ng'),

  ('kocher-luvia-premium-70', 'LÆ°u lÆ°á»£ng hÃºt', '850 mÂ³/h'),
  ('kocher-luvia-premium-70', 'Má»©c á»“n',        'â‰¤ 58 dB'),
  ('kocher-luvia-premium-70', 'Tá»‘c Ä‘á»™ giÃ³',    '3 cáº¥p'),
  ('kocher-luvia-premium-70', 'CÃ´ng suáº¥t',     '180W'),
  ('kocher-luvia-premium-70', 'KÃ­ch thÆ°á»›c',    '700 x 500 x 380 mm'),
  ('kocher-luvia-premium-70', 'ÄÃ¨n chiáº¿u sÃ¡ng','LED 2 x 1.5W'),
  ('kocher-luvia-premium-70', 'Báº£o hÃ nh',      '24 thÃ¡ng'),

  ('kocher-luvia-black-90', 'LÆ°u lÆ°á»£ng hÃºt', '1.100 mÂ³/h'),
  ('kocher-luvia-black-90', 'Má»©c á»“n',        'â‰¤ 56 dB'),
  ('kocher-luvia-black-90', 'Tá»‘c Ä‘á»™ giÃ³',    '3 cáº¥p + Booster'),
  ('kocher-luvia-black-90', 'CÃ´ng suáº¥t',     '210W'),
  ('kocher-luvia-black-90', 'KÃ­ch thÆ°á»›c',    '900 x 500 x 400 mm'),
  ('kocher-luvia-black-90', 'ÄÃ¨n chiáº¿u sÃ¡ng','LED 3 mÃ u'),
  ('kocher-luvia-black-90', 'Báº£o hÃ nh',      '24 thÃ¡ng'),

  ('bep-tu-3-vung', 'Sá»‘ vÃ¹ng náº¥u',     '3 (cáº£m á»©ng tá»«)'),
  ('bep-tu-3-vung', 'Tá»•ng cÃ´ng suáº¥t',  '6.000W'),
  ('bep-tu-3-vung', 'Má»©c nhiá»‡t',       '9 má»©c + Booster'),
  ('bep-tu-3-vung', 'Háº¹n giá»',         '1 - 99 phÃºt'),
  ('bep-tu-3-vung', 'Máº·t kÃ­nh',        'KÃ­nh cÆ°á»ng lá»±c Eurokera'),
  ('bep-tu-3-vung', 'KÃ­ch thÆ°á»›c',      '780 x 450 x 60 mm'),
  ('bep-tu-3-vung', 'KhoÃ©t Ä‘Ã¡',        '740 x 410 mm'),
  ('bep-tu-3-vung', 'Báº£o hÃ nh',        '36 thÃ¡ng'),

  ('may-loc-nuoc-ionic', 'Sá»‘ cáº¥p lá»c',         '10 cáº¥p'),
  ('may-loc-nuoc-ionic', 'LÆ°u lÆ°á»£ng',          '12 lÃ­t/giá»'),
  ('may-loc-nuoc-ionic', 'Ãp lá»±c nÆ°á»›c cáº¥p',    '0.1 - 4 bar'),
  ('may-loc-nuoc-ionic', 'Nhiá»‡t Ä‘á»™ nÆ°á»›c cáº¥p',  '5 - 38 Â°C'),
  ('may-loc-nuoc-ionic', 'Tuá»•i thá» lÃµi',       '12 - 24 thÃ¡ng'),
  ('may-loc-nuoc-ionic', 'KÃ­ch thÆ°á»›c',         '320 x 280 x 480 mm'),
  ('may-loc-nuoc-ionic', 'Báº£o hÃ nh',           '24 thÃ¡ng'),

  ('bo-noi-quartz', 'Sá»‘ mÃ³n',         '5 mÃ³n'),
  ('bo-noi-quartz', 'Váº­t liá»‡u',       'Inox 304 Ä‘Ã¡y tá»«'),
  ('bo-noi-quartz', 'ÄÆ°á»ng kÃ­nh',     '16cm, 20cm, 24cm + 2 náº¯p'),
  ('bo-noi-quartz', 'Kháº£ nÄƒng dÃ¹ng',  'Má»i loáº¡i báº¿p'),
  ('bo-noi-quartz', 'Trá»ng lÆ°á»£ng',    '5.4 kg / bá»™'),
  ('bo-noi-quartz', 'Báº£o hÃ nh',       '24 thÃ¡ng'),

  ('may-rua-bat-compact', 'Sá»©c chá»©a',            '6 bá»™ chÃ©n dÄ©a'),
  ('may-rua-bat-compact', 'ChÆ°Æ¡ng trÃ¬nh rá»­a',    '6 chÆ°Æ¡ng trÃ¬nh'),
  ('may-rua-bat-compact', 'LÆ°á»£ng nÆ°á»›c/chu trÃ¬nh','6 lÃ­t'),
  ('may-rua-bat-compact', 'CÃ´ng suáº¥t',           '1280W'),
  ('may-rua-bat-compact', 'Má»©c á»“n',              '49 dB'),
  ('may-rua-bat-compact', 'KÃ­ch thÆ°á»›c',          '550 x 500 x 438 mm'),
  ('may-rua-bat-compact', 'Báº£o hÃ nh',            '24 thÃ¡ng'),

  ('chau-voi-stream', 'Cháº¥t liá»‡u vÃ²i',    'Äá»“ng thau máº¡ chrome'),
  ('chau-voi-stream', 'Cháº¿ Ä‘á»™ tia',       'Tia tháº³ng + sÆ°Æ¡ng'),
  ('chau-voi-stream', 'Chiá»u dÃ i dÃ¢y',    '60 cm'),
  ('chau-voi-stream', 'Ãp lá»±c hoáº¡t Ä‘á»™ng', '0.05 - 1.0 MPa'),
  ('chau-voi-stream', 'Cháº­u kÃ¨m theo',    'Inox SUS304 760 x 440 mm'),
  ('chau-voi-stream', 'Báº£o hÃ nh',         '60 thÃ¡ng'),

  ('may-hut-mui-smart', 'LÆ°u lÆ°á»£ng hÃºt', '950 mÂ³/h'),
  ('may-hut-mui-smart', 'Má»©c á»“n',        'â‰¤ 57 dB'),
  ('may-hut-mui-smart', 'Tá»‘c Ä‘á»™ giÃ³',    '3 cáº¥p + Auto'),
  ('may-hut-mui-smart', 'CÃ´ng suáº¥t',     '200W'),
  ('may-hut-mui-smart', 'KÃ­ch thÆ°á»›c',    '900 x 500 x 410 mm'),
  ('may-hut-mui-smart', 'ÄÃ¨n chiáº¿u sÃ¡ng','LED 3 mÃ u'),
  ('may-hut-mui-smart', 'Báº£o hÃ nh',      '24 thÃ¡ng');

-- ----- Tin tá»©c -----
INSERT INTO news (id, title, category, excerpt, content, published_at) VALUES
  ('news-smart-kitchen', 'Xu hÆ°á»›ng báº¿p thÃ´ng minh 2026', 'CÃ´ng nghá»‡ báº¿p',
   'Giáº£i phÃ¡p báº¿p Ä‘iá»‡n tá»« vÃ  hÃºt mÃ¹i hiá»‡n Ä‘áº¡i giÃºp tiáº¿t kiá»‡m Ä‘iá»‡n, khÃ´ng gian vÃ  nÃ¢ng cao tráº£i nghiá»‡m náº¥u nÆ°á»›ng.',
   'BÃ i viáº¿t chi tiáº¿t vá» xu hÆ°á»›ng báº¿p thÃ´ng minh nÄƒm 2026 vá»›i cÃ¡c giáº£i phÃ¡p tiáº¿t kiá»‡m Ä‘iá»‡n vÃ  khÃ´ng gian.',
   '2026-05-15'),
  ('news-summer-promo', 'Æ¯u Ä‘Ã£i Ä‘áº§u hÃ¨', 'Khuyáº¿n mÃ£i',
   'Nhiá»u dÃ²ng sáº£n pháº©m báº¿p vÃ  cháº­u vÃ²i giáº£m giÃ¡ háº¥p dáº«n, táº·ng quÃ  vÃ  miá»…n phÃ­ láº¯p Ä‘áº·t cho Ä‘Æ¡n hÃ ng lá»›n.',
   'ChÆ°Æ¡ng trÃ¬nh Æ°u Ä‘Ã£i Ä‘áº§u hÃ¨ Ã¡p dá»¥ng tá»« thÃ¡ng 5 Ä‘áº¿n háº¿t thÃ¡ng 6 nÄƒm 2026.',
   '2026-05-10'),
  ('news-water-health', 'ChÃº Ã½ sá»©c khá»e vá»›i mÃ¡y lá»c nÆ°á»›c', 'Sá»©c khá»e gia Ä‘Ã¬nh',
   'MÃ¡y lá»c nÆ°á»›c cháº¥t lÆ°á»£ng giÃºp gia Ä‘Ã¬nh báº¡n an tÃ¢m vá»›i nguá»“n nÆ°á»›c sáº¡ch má»—i ngÃ y.',
   'HÆ°á»›ng dáº«n chá»n mÃ¡y lá»c nÆ°á»›c phÃ¹ há»£p cho gia Ä‘Ã¬nh.',
   '2026-05-05'),
  ('news-kitchen-design', 'Thiáº¿t káº¿ báº¿p tá»‘i giáº£n', 'Ná»™i tháº¥t',
   'Báº¿p tá»‘i giáº£n, sang trá»ng vÃ  dá»… dá»n dáº¹p Ä‘ang lÃ  lá»±a chá»n hÃ ng Ä‘áº§u cho cÄƒn báº¿p hiá»‡n Ä‘áº¡i.',
   'Gá»£i Ã½ phá»‘i há»£p mÃ u sáº¯c, váº­t liá»‡u vÃ  thiáº¿t bá»‹ cho cÄƒn báº¿p tá»‘i giáº£n.',
   '2026-04-28');

-- ----- TÃ i khoáº£n admin máº«u (máº­t kháº©u: admin123 - bcrypt hash) -----
INSERT INTO admin_users (username, password_hash, full_name, role) VALUES
  ('admin', '$2b$10$7g7e7Y4cYx0nQF1oV0o2b.lsyCvPq8VHEnJh1tPq1dN4gNz9FVrPe', 'Quáº£n trá»‹ viÃªn', 'admin');
