update pizzeria.order_items oi
set pizza  = jsonb_set(oi.pizza, '{crust}', '"regular"', false)
where oi.order_id  = 20 and oi.order_item_id = 5;

update order_items
set pizza = jsonb_set(
        pizza,
        '{toppings, veggies}',
        '[{"tomato": "extra"},  {"spinach":"regular"}]',
        false
            ) where order_id = 20 and order_item_id = 5;

UPDATE pizzeria.order_items
SET pizza = pizza #- '{toppings,meats}'
WHERE order_id = 20 AND order_item_id = 5;