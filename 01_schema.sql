DROP TABLE IF EXISTS orders, order_items, products, customers, reviews, categories;
CREATE TABLE customers (customer_id text PRIMARY KEY, customer_unique_id text, zip text, city text, state text);
CREATE TABLE orders (order_id text PRIMARY KEY, customer_id text, order_status text,
  order_purchase_timestamp timestamp, order_approved_at timestamp, order_delivered_carrier_date timestamp,
  order_delivered_customer_date timestamp, order_estimated_delivery_date timestamp);
CREATE TABLE order_items (order_id text, order_item_id int, product_id text, seller_id text,
  shipping_limit_date timestamp, price numeric(10,2), freight_value numeric(10,2));
CREATE TABLE products (product_id text PRIMARY KEY, product_category_name text, name_length int,
  description_length int, photos_qty int, weight_g int, length_cm int, height_cm int, width_cm int);
CREATE TABLE reviews (review_id text, order_id text, review_score int, title text, message text,
  created_at timestamp, answered_at timestamp);
CREATE TABLE categories (product_category_name text, category_english text);
