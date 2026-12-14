WITH product_metrics AS (
    SELECT
        p.product_id,
        p.name,
        p.category,
        p.unit_cost,
        p.sale_price,
        ROUND(p.sale_price - p.unit_cost, 2) AS unit_margin,
        SUM(s.quantity) AS total_sold,
        ROUND(SUM(s.quantity * p.sale_price), 2) AS total_revenue,
        ROUND(SUM(s.quantity * (p.sale_price - p.unit_cost)), 2) AS total_profit
    FROM products p
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY p.product_id, p.name, p.category, p.unit_cost, p.sale_price
),
benchmarks AS (
    SELECT
        AVG(unit_margin) AS avg_margin,
        AVG(total_sold) AS avg_sold
    FROM product_metrics
)
SELECT
    m.name,
    m.category,
    m.total_sold,
    m.unit_margin,
    m.total_revenue,
    m.total_profit,
    CASE
        WHEN m.unit_margin >= b.avg_margin AND m.total_sold >= b.avg_sold THEN 'Star'
        WHEN m.unit_margin <  b.avg_margin AND m.total_sold >= b.avg_sold THEN 'Plowhorse'
        WHEN m.unit_margin >= b.avg_margin AND m.total_sold <  b.avg_sold THEN 'Puzzle'
        ELSE 'Dog'
    END AS menu_class,
    CASE
        WHEN m.unit_margin >= b.avg_margin AND m.total_sold >= b.avg_sold THEN 'Kaliteyi koru ve menude one cikar'
        WHEN m.unit_margin <  b.avg_margin AND m.total_sold >= b.avg_sold THEN 'Fiyat veya recete maliyetini optimize et'
        WHEN m.unit_margin >= b.avg_margin AND m.total_sold <  b.avg_sold THEN 'Gorunurlugu artir ve capraz satis yap'
        ELSE 'Menuden cikarmayi veya yenilemeyi degerlendir'
    END AS recommended_action
FROM product_metrics m
CROSS JOIN benchmarks b
ORDER BY m.total_profit DESC;
