

USE food_delivery;


INSERT INTO customers (name, email, phone, address) VALUES
('Rahul Sharma', 'rahul.sharma@email.com', '9876543210', '12, MG Road, Bangalore, Karnataka 560001'),
('Priya Patel', 'priya.patel@email.com', '9123456789', '45, Linking Road, Mumbai, Maharashtra 400050');


INSERT INTO restaurants (name, cuisine_type, address, phone, rating, is_open) VALUES
('Spice Garden', 'Indian', '23, Brigade Road, Bangalore, Karnataka 560001', '080-12345678', 4.5, 1),
('Dragon Palace', 'Chinese', '67, Anna Salai, Chennai, Tamil Nadu 600002', '044-87654321', 4.2, 1),
('La Bella Italia', 'Italian', '8, Connaught Place, New Delhi 110001', '011-55556666', 4.7, 1);


INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, image_url) VALUES
-- Starters
(1, 'Paneer Tikka', 'Soft paneer cubes marinated in spices, grilled to perfection', 249.00, 'Starters', 1, 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=400'),
(1, 'Veg Samosa (4 pcs)', 'Crispy pastry shells stuffed with spiced potatoes and peas', 99.00, 'Starters', 1, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400'),
-- Mains
(1, 'Butter Chicken', 'Tender chicken in a rich, creamy tomato-based sauce', 349.00, 'Mains', 1, 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=400'),
(1, 'Dal Makhani', 'Slow-cooked black lentils in a buttery, aromatic gravy', 229.00, 'Mains', 1, 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=400'),
-- Desserts
(1, 'Gulab Jamun (2 pcs)', 'Soft milk solid dumplings soaked in rose-flavored syrup', 89.00, 'Desserts', 1, 'https://images.unsplash.com/photo-1666705526438-97f7fef9e4be?w=400'),
-- Drinks
(1, 'Mango Lassi', 'Refreshing chilled yogurt drink blended with Alphonso mango', 119.00, 'Drinks', 1, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400');


INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, image_url) VALUES
(2, 'Spring Rolls (6 pcs)', 'Crispy golden rolls stuffed with mixed vegetables and noodles', 189.00, 'Starters', 1, 'https://images.unsplash.com/photo-1548869206-93b036e8f715?w=400'),
(2, 'Kung Pao Chicken', 'Diced chicken stir-fried with peanuts, chili, and vegetables', 389.00, 'Mains', 1, 'https://images.unsplash.com/photo-1525755662778-989d0524087e?w=400');


INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, image_url) VALUES
(3, 'Margherita Pizza', 'Classic pizza with tomato sauce, fresh mozzarella, and basil', 449.00, 'Mains', 1, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400'),
(3, 'Tiramisu', 'Classic Italian dessert with layers of coffee-soaked ladyfingers and mascarpone', 299.00, 'Desserts', 1, 'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?w=400');


INSERT INTO delivery_persons (name, phone, email, vehicle_type, is_available, current_location, rating) VALUES
('Amit Kumar', '9000000001', 'amit.kumar@delivery.com', 'bike', 1, 'MG Road, Bangalore', 4.8),
('Suresh Rao', '9000000002', 'suresh.rao@delivery.com', 'scooter', 1, 'Indiranagar, Bangalore', 4.6),
('Vikram Singh', '9000000003', 'vikram.singh@delivery.com', 'bike', 0, 'Koramangala, Bangalore', 4.9);


INSERT INTO orders (customer_id, restaurant_id, delivery_person_id, total_amount, delivery_address, status, payment_method) VALUES
(1, 1, 1, 717.00, '12, MG Road, Bangalore, Karnataka 560001', 'delivered', 'upi'),
(2, 2, NULL, 578.00, '45, Linking Road, Mumbai, Maharashtra 400050', 'placed', 'cash');


-- Order 1: Butter Chicken (349) + Mango Lassi (119) + Gulab Jamun (89 * 2 = 178) = 646... let's keep it simple
INSERT INTO order_items (order_id, menu_item_id, quantity, unit_price) VALUES
(1, 3, 1, 349.00),   -- Butter Chicken
(1, 6, 2, 119.00),   -- Mango Lassi x2
(1, 5, 1, 89.00),    -- Gulab Jamun
(2, 7, 2, 189.00),   -- Spring Rolls x2
(2, 8, 1, 389.00);   -- Kung Pao Chicken


INSERT INTO order_tracking (order_id, status, updated_by, notes, timestamp) VALUES
(1, 'placed', 'customer', 'Order placed successfully', '2026-04-08 10:00:00'),
(1, 'confirmed', 'restaurant', 'Restaurant confirmed your order', '2026-04-08 10:05:00'),
(1, 'preparing', 'restaurant', 'Chef is preparing your food', '2026-04-08 10:15:00'),
(1, 'out_for_delivery', 'system', 'Amit Kumar is on the way', '2026-04-08 10:40:00'),
(1, 'delivered', 'delivery', 'Order delivered successfully. Enjoy your meal!', '2026-04-08 11:05:00');


INSERT INTO order_tracking (order_id, status, updated_by, notes, timestamp) VALUES
(2, 'placed', 'customer', 'Order placed successfully', '2026-04-08 12:00:00');


INSERT INTO reviews (order_id, customer_id, restaurant_id, rating, comment) VALUES
(1, 1, 1, 5, 'Absolutely delicious! The Butter Chicken was perfect and delivery was very fast. Will definitely order again!');
