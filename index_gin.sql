
explain (analyse, costs off)
select count(*) from order_items
where pizza -> 'type' = '"custom"';


EXPLAIN (analyze, costs off)
SELECT count(*)
FROM pizzeria.order_items
WHERE pizza @> '{"type": "custom"}';

explain (analyse, costs off)
select count(*) from order_items
where pizza ->> 'size' = 'large'

create index idx_pizza_type on pizzeria.order_items ((pizza ->> 'type'));

CREATE INDEX idx_pizza_orders_gin
    ON pizzeria.order_items
    USING GIN(pizza);

## gin nao padrao, indexa apenas caminhos
CREATE INDEX idx_pizza_orders_paths_ops_gin
    ON pizzeria.order_items
    USING GIN (pizza jsonb_path_ops);


EXPLAIN (analyze, costs off)
SELECT count(*)
FROM pizzeria.order_items
WHERE pizza @> '{"toppings":{"cheese":[{"cheddar":"regular"}]}}';