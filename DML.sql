-- 2) DML INSERT
-- Persons 1-7 customers, 8-10 delivery boys
INSERT INTO person (full_name, email, password_hash, person_type) VALUES
('Ahmet Yilmaz', 'ahmet.yilmaz@gmail.com', 'hash_a1', 'Customer'),
('Elif Demir', 'elif.demir@outlook.com', 'hash_a2', 'Customer'),
('Mehmet Kaya', 'mehmet.kaya@gmail.com', 'hash_a3', 'Customer'),
('Ayse Celik', 'ayse.celik@yahoo.com', 'hash_a4', 'Customer'),
('John Smith', 'john.smith@gmail.com', 'hash_a5', 'Customer'),
('Maria Garcia', 'maria.garcia@outlook.com', 'hash_a6', 'Customer'),
('Zeynep Arslan', 'zeynep.arslan@gmail.com', 'hash_a7', 'Customer'),
('Can Ozturk', 'can.ozturk@deliver.com', 'hash_d1', 'DeliveryBoy'),
('Burak Sahin', 'burak.sahin@deliver.com', 'hash_d2', 'DeliveryBoy'),
('Deniz Aydin', 'deniz.aydin@deliver.com', 'hash_d3', 'DeliveryBoy');

INSERT INTO person_phone (person_id, phone) VALUES
(1, '+905331110001'), (2, '+905331110002'), (3, '+905331110003'),
(4, '+905331110004'), (5, '+905331110005'), (6, '+905331110006'),
(7, '+905331110007'), (8, '+905331110008'), (9, '+905331110009'),
(10, '+905331110010');

INSERT INTO customer (person_id, registration_date) VALUES
(1, '2026-01-15'), (2, '2026-02-20'), (3, '2026-03-05'), (4, '2026-04-18'),
(5, '2026-06-02'), (6, '2026-08-11'), (7, '2026-10-25');

INSERT INTO delivery_boy (person_id, vehicle_type, vehicle_number, availability_status) VALUES
(8,  'Motorbike', 'NC-101', 'Available'),
(9,  'Bicycle',   'NC-202', 'Busy'),
(10, 'Car',       'NC-303', 'Available');

INSERT INTO restaurant (name, email, address) VALUES
('Kebab House', 'info@kebabhouse.com', 'Ataturk Ave 12, Nicosia'),
('Pizza Palace', 'hello@pizzapalace.com', 'Harbour St 5, Kyrenia'),
('Sushi Zen', 'contact@sushizen.com', 'Salamis Rd 44, Famagusta');

INSERT INTO restaurant_phone (restaurant_id, phone) VALUES
(1, '+903922220001'), (2, '+903922220002'), (3, '+903922220003');

INSERT INTO restaurant_opening_hours (restaurant_id, opening_hours) VALUES
(1, '10:00-23:00'), (2, '11:00-00:00'), (3, '12:00-22:30');

INSERT INTO menu (restaurant_id, menu_name, description) VALUES
(1, 'Main Dishes',        'Grilled specialties'),
(1, 'Starters & Desserts', 'Mezze and sweets'),
(2, 'Pizzas',             'Stone-baked pizzas'),
(2, 'Sides & Desserts',   'Sides and sweets'),
(3, 'Sushi',              'Fresh sushi selection'),
(3, 'Starters',           'Soups and small plates');

INSERT INTO food (restaurant_id, name, description, price, is_available) VALUES
(1, 'Adana Kebab',    'Spicy minced lamb kebab',      12.50, TRUE),
(1, 'Chicken Shish',  'Marinated grilled chicken',    10.00, TRUE),
(1, 'Hummus',         'Chickpea dip with olive oil',   4.50, TRUE),
(1, 'Baklava',        'Pistachio baklava',             5.00, TRUE),
(2, 'Margherita',     'Tomato, mozzarella, basil',     9.00, TRUE),
(2, 'Pepperoni',      'Pepperoni and mozzarella',     11.00, TRUE),
(2, 'Tiramisu',       'Classic Italian dessert',       5.50, TRUE),
(2, 'Garlic Bread',   'Toasted garlic butter bread',   3.50, TRUE),
(3, 'Salmon Nigiri',  'Two pieces of salmon nigiri',   8.00, TRUE),
(3, 'Miso Soup',      'Traditional miso soup',         9.50, TRUE),
(3, 'California Roll','Crab, avocado, cucumber',       3.00, TRUE),
(3, 'Edamame',        'Steamed soybeans',              3.50, FALSE);

INSERT INTO menu_food (menu_id, food_id) VALUES
(1,1), (1,2), (1,3), (2,3), (2,4),
(3,5), (3,6), (4,7), (4,8),
(5,9), (5,10), (6,11), (6,12);

INSERT INTO address (customer_id, street, city, postal_code, delivery_instructions) VALUES
(1, 'Girne Ave 10',   'Nicosia',   '99010', 'Ring the bell twice'),
(2, 'Sea View St 22', 'Kyrenia',   '99300', 'Leave at the door'),
(3, 'Palm Rd 7',      'Famagusta', '99450', NULL),
(4, 'Ataturk Sq 3',   'Nicosia',   '99010', 'Call on arrival'),
(5, 'Harbour Lane 15','Kyrenia',   '99300', 'Apartment 4B'),
(6, 'Dereboyu St 9',  'Nicosia',   '99020', NULL),
(1, 'Beach Rd 31',    'Kyrenia',   '99300', 'Office building, 2nd floor');

INSERT INTO cart (customer_id, created_at, status) VALUES
(1, '2026-12-11 10:15', 'Active'),
(2, '2026-12-11 18:40', 'Active'),
(3, '2026-12-10 19:50', 'Converted'),
(4, '2026-11-01 09:00', 'Abandoned');

INSERT INTO cart_item (cart_id, food_id, quantity, unit_price) VALUES
(1, 5, 1, 9.00), (1, 8, 2, 3.50),
(2, 9, 1, 8.00), (2, 11, 1, 3.00),
(3, 5, 2, 9.00), (3, 8, 1, 3.50),
(4, 1, 1, 12.50);

INSERT INTO orders (customer_id, restaurant_id, address_id, order_date, status, total_amount) VALUES
(1, 1, 1, '2026-11-02 12:30', 'Delivered',  29.50),
(2, 2, 2, '2026-11-05 19:10', 'Delivered',  31.00),
(3, 3, 3, '2026-11-10 20:00', 'Delivered',  28.50),
(1, 2, 7, '2026-11-15 13:45', 'Delivered',  25.50),
(4, 1, 4, '2026-11-20 18:20', 'Delivered',  30.00),
(5, 3, 5, '2026-12-01 21:05', 'On the Way', 25.00),
(6, 1, 6, '2026-12-05 12:00', 'Cancelled',  12.50),
(2, 1, 2, '2026-12-08 19:30', 'Preparing',  27.00),
(3, 2, 3, '2026-12-10 20:15', 'Pending',    21.50);

INSERT INTO order_item (order_id, food_id, quantity, unit_price) VALUES
(1, 1, 2, 12.50), (1, 3, 1, 4.50),
(2, 5, 1, 9.00),  (2, 6, 1, 11.00), (2, 7, 2, 5.50),
(3, 9, 2, 8.00),  (3, 10, 1, 9.50), (3, 11, 1, 3.00),
(4, 6, 2, 11.00), (4, 8, 1, 3.50),
(5, 2, 2, 10.00), (5, 4, 2, 5.00),
(6, 10, 2, 9.50), (6, 11, 2, 3.00),
(7, 1, 1, 12.50),
(8, 1, 1, 12.50), (8, 2, 1, 10.00), (8, 3, 1, 4.50),
(9, 5, 2, 9.00),  (9, 8, 1, 3.50);

INSERT INTO payment (order_id, amount, payment_method, payment_status, paid_at) VALUES
(1, 29.50, 'Card',   'Paid',     '2026-11-02 12:31'),
(2, 31.00, 'Cash',   'Paid',     '2026-11-05 19:55'),
(3, 28.50, 'Card',   'Paid',     '2026-11-10 20:01'),
(4, 25.50, 'Card',   'Failed',   NULL),
(4, 25.50, 'Online', 'Paid',     '2026-11-15 13:48'),
(5, 30.00, 'Cash',   'Paid',     '2026-11-20 19:05'),
(6, 25.00, 'Card',   'Paid',     '2026-12-01 21:06'),
(7, 12.50, 'Card',   'Refunded', '2026-12-05 12:20'),
(8, 27.00, 'Card',   'Pending',  NULL);

INSERT INTO delivery (order_id, delivery_boy_id, assigned_at, delivered_at, delivery_status) VALUES
(1, 8,  '2026-11-02 12:40', '2026-11-02 13:05', 'Delivered'),
(2, 9,  '2026-11-05 19:20', '2026-11-05 19:55', 'Delivered'),
(3, 10, '2026-11-10 20:10', '2026-11-10 20:40', 'Delivered'),
(4, 8,  '2026-11-15 13:55', '2026-11-15 14:15', 'Delivered'),
(5, 9,  '2026-11-20 18:30', '2026-11-20 19:05', 'Delivered'),
(6, 10, '2026-12-01 21:15', NULL,               'On the Way'),
(8, 8,  '2026-12-08 19:45', NULL,               'Assigned');

-- 3) DML UPDATE / DELETE
-- UPDATE 1: 10% price increase for Baklava
UPDATE food SET price = ROUND(price * 1.10, 2) WHERE name = 'Baklava';

-- UPDATE 2: mark a delivery boy as busy
UPDATE delivery_boy SET availability_status = 'Busy' WHERE person_id = 8;

-- UPDATE 3: order 9 moves from Pending to Preparing
UPDATE orders SET status = 'Preparing' WHERE order_id = 9;

-- UPDATE 4: the pending payment of order 8 is paid
UPDATE payment SET payment_status = 'Paid', paid_at = '2026-12-08 19:35'
WHERE order_id = 8 AND payment_status = 'Pending';

-- DELETE 1: add a temporary customer, then delete it (cascades to customer)
INSERT INTO person (full_name, email, password_hash, person_type)
VALUES ('Temp User', 'temp.user@test.com', 'hash_t', 'Customer');
INSERT INTO person_phone (person_id, phone)
SELECT person_id, '+905339999999' FROM person WHERE email = 'temp.user@test.com';
INSERT INTO customer (person_id)
SELECT person_id FROM person WHERE email = 'temp.user@test.com';
DELETE FROM person WHERE email = 'temp.user@test.com';

-- DELETE 2: remove the abandoned cart (its items are deleted by cascade)
DELETE FROM cart WHERE status = 'Abandoned';

-- Show the inserted records (take screenshots of these for the report)
SELECT * FROM person;
SELECT * FROM person_phone;
SELECT * FROM customer;
SELECT * FROM delivery_boy;
SELECT * FROM restaurant;
SELECT * FROM restaurant_phone;
SELECT * FROM restaurant_opening_hours;
SELECT * FROM menu;
SELECT * FROM food;
SELECT * FROM menu_food;
SELECT * FROM address;
SELECT * FROM cart;
SELECT * FROM cart_item;
SELECT * FROM orders;
SELECT * FROM order_item;
SELECT * FROM payment;
SELECT * FROM delivery;
