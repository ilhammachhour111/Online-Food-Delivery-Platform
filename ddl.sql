-- 0) CLEAN START (safe to re-run)
DROP TABLE IF EXISTS delivery, payment, order_item, orders, cart_item, cart,
                     address, menu_food, food, menu, restaurant_opening_hours,
                     restaurant_phone, restaurant, delivery_boy, customer,
                     person_phone, person CASCADE;

-- 1) DDL
-- PERSON (supertype of the disjoint ISA)
CREATE TABLE person (
    person_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    person_type VARCHAR(15) NOT NULL
        CHECK (person_type IN ('Customer', 'DeliveryBoy')),
    UNIQUE (person_id, person_type) -- needed for the disjoint ISA FKs
);

-- PERSON.Phone is multivalued .
CREATE TABLE person_phone (
    person_id INT NOT NULL REFERENCES person (person_id) ON DELETE CASCADE,
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (person_id, phone)
);

-- CUSTOMER (subtype). person_type is forced to 'Customer' => disjointness
CREATE TABLE customer (
    person_id INT PRIMARY KEY,
    person_type VARCHAR(15) NOT NULL DEFAULT 'Customer'
        CHECK (person_type = 'Customer'),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    FOREIGN KEY (person_id, person_type)
        REFERENCES person (person_id, person_type) ON DELETE CASCADE
);

-- DELIVERY_BOY (subtype)
CREATE TABLE delivery_boy (
    person_id INT PRIMARY KEY,
    person_type VARCHAR(15) NOT NULL DEFAULT 'DeliveryBoy'
        CHECK (person_type = 'DeliveryBoy'),
    vehicle_type VARCHAR(30) NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL UNIQUE,
    availability_status VARCHAR(15) NOT NULL DEFAULT 'Available'
        CHECK (availability_status IN ('Available', 'Busy', 'Offline')),
    FOREIGN KEY (person_id, person_type)
        REFERENCES person (person_id, person_type) ON DELETE CASCADE
);

CREATE TABLE restaurant (
    restaurant_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL
);

-- RESTAURANT.Phone is multivalued .
CREATE TABLE restaurant_phone (
    restaurant_id INT NOT NULL REFERENCES restaurant (restaurant_id) ON DELETE CASCADE,
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (restaurant_id, phone)
);

-- RESTAURANT.OpeningHours is multivalued .
CREATE TABLE restaurant_opening_hours (
    restaurant_id INT NOT NULL REFERENCES restaurant (restaurant_id) ON DELETE CASCADE,
    opening_hours VARCHAR(60) NOT NULL,
    PRIMARY KEY (restaurant_id, opening_hours)
);

-- restaurant "offers" menu (total participation of MENU)
CREATE TABLE menu (
    menu_id SERIAL PRIMARY KEY,
    restaurant_id INT NOT NULL REFERENCES restaurant (restaurant_id) ON DELETE CASCADE,
    menu_name VARCHAR(80) NOT NULL,
    description VARCHAR(200),
    UNIQUE (restaurant_id, menu_name)
);

-- restaurant "prepares" food (total participation of FOOD)
CREATE TABLE food (
    food_id SERIAL PRIMARY KEY,
    restaurant_id INT NOT NULL REFERENCES restaurant (restaurant_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(200),
    price NUMERIC(8,2) NOT NULL CHECK (price > 0),
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (restaurant_id, name)
);

-- M:N relationship "includes" between MENU and FOOD
CREATE TABLE menu_food (
    menu_id INT NOT NULL REFERENCES menu (menu_id) ON DELETE CASCADE,
    food_id INT NOT NULL REFERENCES food (food_id) ON DELETE CASCADE,
    PRIMARY KEY (menu_id, food_id)
);

CREATE TABLE address (
    address_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer (person_id) ON DELETE CASCADE,
    street VARCHAR(150) NOT NULL,
    city VARCHAR(60) NOT NULL,
    postal_code VARCHAR(10) NOT NULL,
    delivery_instructions VARCHAR(200)
);

CREATE TABLE cart (
    cart_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer (person_id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(15) NOT NULL DEFAULT 'Active'
        CHECK (status IN ('Active', 'Converted', 'Abandoned'))
);

-- 1:1 "active cart": at most one Active cart per customer
CREATE UNIQUE INDEX one_active_cart_per_customer
    ON cart (customer_id) WHERE status = 'Active';

CREATE TABLE cart_item (
    cart_item_id SERIAL PRIMARY KEY,
    cart_id INT NOT NULL REFERENCES cart (cart_id) ON DELETE CASCADE,
    food_id INT NOT NULL REFERENCES food (food_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(8,2) NOT NULL CHECK (unit_price > 0),
    UNIQUE (cart_id, food_id)
);

-- "ORDER" is a reserved word, so the table is called orders
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer (person_id),
    restaurant_id INT NOT NULL REFERENCES restaurant (restaurant_id),
    address_id INT NOT NULL REFERENCES address (address_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(15) NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'Preparing', 'On the Way', 'Delivered', 'Cancelled')),
    total_amount NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);

CREATE TABLE order_item (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    food_id INT NOT NULL REFERENCES food (food_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(8,2) NOT NULL CHECK (unit_price > 0),
    UNIQUE (order_id, food_id)
);

CREATE TABLE payment (
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(20) NOT NULL
        CHECK (payment_method IN ('Card', 'Cash', 'Online')),
    payment_status VARCHAR(15) NOT NULL DEFAULT 'Pending'
        CHECK (payment_status IN ('Pending', 'Paid', 'Failed', 'Refunded')),
    paid_at TIMESTAMP
);

-- 0..1 delivery per order (UNIQUE order_id), total participation of DELIVERY
CREATE TABLE delivery (
    delivery_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL UNIQUE REFERENCES orders (order_id) ON DELETE CASCADE,
    delivery_boy_id INT NOT NULL REFERENCES delivery_boy (person_id),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMP,
    delivery_status VARCHAR(15) NOT NULL DEFAULT 'Assigned'
        CHECK (delivery_status IN ('Assigned', 'On the Way', 'Delivered', 'Failed')),
    CHECK (delivered_at IS NULL OR delivered_at >= assigned_at)
);
