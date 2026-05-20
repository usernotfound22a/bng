-- =====================================================================
-- Bliss and Glow Seed Data
-- Run this AFTER schema.sql
-- Default admin login:  admin@blissandglow.com  /  Admin@123
-- (BCrypt hash below was generated for "Admin@123")
-- =====================================================================
USE blissandglow_db;

-- ---------------------------------------------------------------------
-- Default admin (password: Admin@123 — BCrypt hashed)
-- ---------------------------------------------------------------------
INSERT INTO users (full_name, email, phone, password_hash, dob, address, role, status) VALUES
('System Administrator', 'admin@blissandglow.com', '9800000000',
 '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
 '1990-01-01', 'Pokhara, Nepal', 'ADMIN', 'APPROVED');

-- A sample approved customer for testing (password: Customer@123)
INSERT INTO users (full_name, email, phone, password_hash, dob, address, role, status) VALUES
('Demo Customer', 'demo@blissandglow.com', '9811111111',
 '$2a$10$bV6SgDQpQ8lJbGY4sTjGm.5n5Vh8OmzS5nJ3Ix6VJhO9xNT5N0L9C',
 '1998-05-15', 'Kathmandu, Nepal', 'CUSTOMER', 'APPROVED');

-- ---------------------------------------------------------------------
-- Categories
-- ---------------------------------------------------------------------
INSERT INTO categories (name, description) VALUES
('Haircare', 'Hair oils, shampoos and hair care products'),
('Skincare',  'Cleansers, moisturizers, serums, sunscreen and body care'),
('Makeup',    'Foundation, lipstick, blush and other makeup products');

-- ---------------------------------------------------------------------
-- Products — 20 items mapped to /assets/images/products/1.jpeg .. 20.jpeg
-- (You can rename / re-describe these freely; the image paths stay the same.)
-- ---------------------------------------------------------------------
INSERT INTO products
    (name, brand, description, price, stock_quantity, category_id, image_path, sku) VALUES
('Madagascar Centella Light Cleansing Oil', 'SKIN1004',
 'A gentle cleansing oil made with pure Centella from Madagascar. Removes makeup and impurities while soothing the skin.',
 1850.00, 30, 2, '/assets/images/products/Images/Madagascar Centella Light Cleansing Oil.jpeg', 'BNG-CLN-001'),

('Hydrating Daily Moisturizer', 'Bliss & Glow',
 'A lightweight daily moisturizer that locks in hydration for up to 24 hours. Suitable for all skin types.',
 1450.00, 50, 2, '/assets/images/products/Images/Hydrating Daily Moisturizer.jpeg', 'BNG-MST-002'),

('Vitamin C Brightening Serum', 'Bliss & Glow',
 '15% vitamin C serum that brightens dull skin and fades dark spots over time.',
 2250.00, 25, 2, '/assets/images/products/Images/Vitamin C Brightening Serum.jpeg', 'BNG-SER-003'),

('Niacinamide 10% Pore Refining Serum', 'Bliss & Glow',
 'Minimizes the appearance of pores and balances oily skin.',
 1750.00, 35, 2, '/assets/images/products/Images/Niacinamide 10% Pore Refining.jpeg', 'BNG-SER-004'),

('Soft Pinch Liquid Lipstick', 'Rare Beauty',
 'A weightless, hydrating liquid lipstick with a soft matte finish.',
 1950.00, 40, 3, '/assets/images/products/Images/Soft Pinch Liquid Lipstick.jpeg', 'BNG-LIP-005'),

('Mineral SPF 50 Sunscreen', 'Bliss & Glow',
 'Broad-spectrum mineral sunscreen with a non-greasy finish. Reef-safe.',
 1650.00, 45, 2, '/assets/images/products/Images/Mineral SPF 50 Sunscreen.jpeg', 'BNG-SUN-006'),

('Glow Drops Illuminating Serum', 'Bliss & Glow',
 'Pearlescent drops that give skin a healthy, lit-from-within glow.',
 2150.00, 20, 2, '/assets/images/products/Images/Glows Drops Illuminating Serum.jpeg', 'BNG-SER-007'),

('Rosehip Replenishing Night Cream', 'Bliss & Glow',
 'Rich night cream infused with rosehip oil to repair and hydrate while you sleep.',
 1950.00, 28, 2, '/assets/images/products/Images/Rosehip Replenishing Night.jpeg', 'BNG-MST-008'),

('Gentle Foaming Face Wash', 'Bliss & Glow',
 'Sulphate-free foaming cleanser that respects your skin barrier.',
 1150.00, 60, 2, '/assets/images/products/Images/Gentle Foaming Face Wash.jpeg', 'BNG-CLN-009'),

('Hyaluronic Acid Hydra Serum', 'Bliss & Glow',
 'Multi-weight hyaluronic acid serum for intense, layered hydration.',
 1850.00, 32, 2, '/assets/images/products/Images/Hyaluronic Acid Hydra Serum.jpeg', 'BNG-SER-010'),

('Tinted Lip Balm - Petal', 'Bliss & Glow',
 'A nourishing tinted balm with a soft pink wash of color.',
 950.00, 55, 3, '/assets/images/products/Images/Tinted Lip Balm - Petal.jpeg', 'BNG-LIP-011'),

('Velvet Matte Lipstick - Mauve', 'Bliss & Glow',
 'A long-wearing matte lipstick that does not dry out the lips.',
 1450.00, 38, 3, '/assets/images/products/Images/Velvet Mattee Lipstick - Mauve.jpeg', 'BNG-LIP-012'),

('Soft Focus Liquid Foundation', 'Bliss & Glow',
 'Buildable medium coverage foundation in 12 shades, with a natural satin finish.',
 2450.00, 22, 3, '/assets/images/products/Images/Soft Focus Liquid Foundation.jpeg', 'BNG-MUP-013'),

('Cream Blush - Sunset', 'Bliss & Glow',
 'Dewy cream blush that blends seamlessly for a flushed look.',
 1350.00, 30, 3, '/assets/images/products/Images/Cream Blush - Sunset.jpeg', 'BNG-MUP-014'),

('Lengthening Mascara', 'Bliss & Glow',
 'Smudge-proof mascara that lifts and lengthens lashes without clumping.',
 1250.00, 50, 3, '/assets/images/products/Images/Lengthening Mascara.jpeg', 'BNG-MUP-015'),

('Brightening Eye Cream', 'Bliss & Glow',
 'A caffeine-and-peptide eye cream that targets dark circles and puffiness.',
 1750.00, 25, 2, '/assets/images/products/Images/Brightening Eye Cream.jpeg', 'BNG-MST-016'),

('Exfoliating AHA/BHA Toner', 'Bliss & Glow',
 'A weekly chemical exfoliant that smooths texture and unclogs pores.',
 1550.00, 30, 2, '/assets/images/products/Images/Exfoliationg AHABHA  Toner.jpeg', 'BNG-CLN-017'),

('Body Glow Lotion', 'Bliss & Glow',
 'Silky body lotion infused with shea butter and a subtle shimmer.',
 1450.00, 40, 2, '/assets/images/products/Images/Body Glow Lotion.jpeg', 'BNG-BDY-018'),

('Coffee Body Scrub', 'Bliss & Glow',
 'Energizing coffee-and-coconut body scrub for soft, glowing skin.',
 1250.00, 35, 2, '/assets/images/products/Images/Coffee Body Scrub.jpeg', 'BNG-BDY-019'),

('Lip Sleeping Mask - Berry', 'Bliss & Glow',
 'An overnight lip mask that wakes up lips soft, plump and pink.',
 1150.00, 45, 3, '/assets/images/products/Images/Lip Sleeping Mask - Berry.jpeg', 'BNG-LIP-020'),

('Organic Jojoba Oil', 'Bliss & Glow',
 'Pure cold-pressed jojoba oil that balances, moisturizes, and nourishes skin and hair.',
 1650.00, 30, 2, '/assets/images/products/Images/Organic Jojoba Oil.jpeg', 'BNG-SER-021'),

('Rosemary Hair Oil', 'Bliss & Glow',
 'Stimulating rosemary-infused hair oil that promotes growth and adds shine.',
 1350.00, 40, 1, '/assets/images/products/Images/Rosemarry Hair Oil.jpeg', 'BNG-BDY-022'),

('Shampoo Hair Brush', 'Bliss & Glow',
 'Scalp-massaging shampoo brush for deeper cleanse and improved circulation.',
 850.00, 50, 1, '/assets/images/products/Images/Shampoo Hair Brush.jpeg', 'BNG-BDY-023'),

('Sunsilk Hair Shampoo', 'Sunsilk',
 'Nourishing shampoo for smooth, manageable hair with a long-lasting fresh scent.',
 750.00, 60, 1, '/assets/images/products/Images/Sunsilk Hair Shampoo.jpeg', 'BNG-BDY-024'),

('Vatika Oliva Hair Oil', 'Vatika',
 'Enriched with olive extracts and natural herbs for deep conditioning and strength.',
 1150.00, 45, 1, '/assets/images/products/Images/Vatika Oliva Hair Oil.jpeg', 'BNG-BDY-025');
