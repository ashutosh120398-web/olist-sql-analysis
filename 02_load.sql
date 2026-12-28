-- Run with psql from the project folder
\copy customers FROM 'data/olist_customers_dataset.csv' CSV HEADER
\copy orders FROM 'data/olist_orders_dataset.csv' CSV HEADER
\copy order_items FROM 'data/olist_order_items_dataset.csv' CSV HEADER
\copy products FROM 'data/olist_products_dataset.csv' CSV HEADER
\copy reviews FROM 'data/olist_order_reviews_dataset.csv' CSV HEADER
\copy categories FROM 'data/product_category_name_translation.csv' CSV HEADER
