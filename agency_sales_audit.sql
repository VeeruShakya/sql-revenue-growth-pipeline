WITH raw_client_data AS (
    SELECT 'A-101' AS agent_id, '  LaptOp ' AS product, '1500' AS price_usd, '2026-02-01' AS sale_date UNION ALL
    SELECT 'A-101', 'Mouse', NULL, '2026-02-02' UNION ALL
    SELECT 'B-202', ' KEYBOARD   ', '100', '2026-02-01' UNION ALL
    SELECT 'B-202', 'laptop', '1500', '2026-02-03' UNION ALL
    SELECT 'A-101', ' MoUse ', '50', '2026-02-04'
),
cleaned_data AS (
select agent_id,
sale_date,
lower(Trim(product)) as clean_product,
COALESCE(price_usd::INTEGER, 0) AS clean_price,
SUM(COALESCE(price_usd::INTEGER, 0)) OVER(PARTITION BY agent_id) AS agent_total_revenue,
dense_rank() OVER(PARTITION BY agent_id ORDER BY COALESCE(price_usd::INTEGER, 0) DESC) AS sale_rank 
from raw_client_data    
)
SELECT 
    agent_id,
    sale_date,
    clean_product,
    clean_price,
    LAG(clean_price) OVER(PARTITION BY agent_id ORDER BY sale_date) AS previous_sale_price,
    
    clean_price - LAG(clean_price) OVER(PARTITION BY agent_id ORDER BY sale_date) AS revenue_growth

FROM cleaned_data;














