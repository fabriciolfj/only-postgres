SELECT order_id,
       order_item_id,
       pizza->'size' as pizza_size,
       pizza->>'crust' as pizza_crust,
    pizza -> 'toppings' -> 'veggies' -> 0 ->> 'onion' as veggies_toppings
FROM pizzeria.order_items
WHERE order_id = 100;



SELECT
    order_id, order_item_id,
    pizza->'toppings'->'meats' as meats
FROM pizzeria.order_items
WHERE pizza->'toppings' ? 'meats'
ORDER BY order_id LIMIT 5;


select * from order_items
where exists (
    select 1
    from jsonb_array_elements(pizza -> 'toppings' -> 'meats') as meats
    where meats ? 'sausage'
)
order by order_id limit 5


select count(*) from order_items o
where o.pizza @> '{"crust" : "gluten_free"}';


## e pizza contem os chave valor do lado direito
SELECT count(*)
FROM pizzeria.order_items
WHERE pizza @> '{"crust": "gluten_free",
"type": "custom", "toppings": {"veggies": [{"tomato": "extra"}]}}';


SELECT count(*)
FROM pizzeria.order_items
WHERE pizza @> '{"crust": "gluten_free", "type": "custom"}' AND
    pizza->'toppings'->'veggies' @> '[{"tomato": "extra"}]';


SELECT
    order_id, order_item_id,
    pizza->'toppings'->'meats' AS meats
FROM pizzeria.order_items
WHERE jsonb_path_exists(pizza, '$.toppings.meats[*] ? (exists(@.sausage))')
ORDER BY order_id LIMIT 5;

select
    count(*) as total_cnt,
    jsonb_path_query(pizza, '$.type') as pizza_type
from order_items
group by pizza_type order by total_cnt desc;


select
    count(*) as total_cnt,
    jsonb_object_keys(
            jsonb_path_query(pizza, '$.toppings.cheese[*]')
    ) as cheese
from order_items
group by cheese order by total_cnt;



select
    count(*) as total_cnt,
    pizza -> 'type' as pizza_type
from order_items
where jsonb_path_exists(pizza,
                        '$.toppings.cheese[*] ? (exists(@.parmesan))'
      ) group by pizza_type order by total_cnt;


select count(*) from order_items
where jsonb_path_exists(pizza,
                        '$ ? (@.type == "custom") .toppings.cheese[*].parmesan ? (@ == "extra")');


select count(*) from order_items
where jsonb_path_exists(pizza,
                        '$ ? (@.type == "custom")');

select count(*) from  order_items
where jsonb_path_exists(pizza,
                        '$ ? ($.type == "custom") .toppings.cheese[*].parmesan ? (@ == "extra")'
      )


    {"size": "extra_large", "type": "pepperoni", "crust": "gluten_free", "sauce": "marinara", "toppings": {"meats": [{"salami": "regular"}], "cheese": [{"mozzarella": "regular"}]}}