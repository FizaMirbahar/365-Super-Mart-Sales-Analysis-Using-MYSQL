----1
/*
 SELECT
    store_id,
    (quantity_sold_after_promo-quantity_sold_before_promo) * base_price AS inc_revenue
FROM fact_events
GROUP BY store_id 
ORDER BY inc_revenue Desc
LIMIT 10; */


----2
/*
SELECT 
store_id,
(quantity_sold_after_promo-quantity_sold_before_promo) AS inc_sold_units
FROM fact_events
ORDER BY inc_sold_units ASC
LIMIT 10; 
*/


---3
/*
SELECT 
    s.city,
    s.store_id,
    SUM(e.quantity_sold_after_promo - e.quantity_sold_before_promo) AS sales_lift
FROM 
    fact_events e
JOIN 
    dim_stores s ON e.store_id = s.store_id
GROUP BY 
    s.city, s.store_id
ORDER BY 
    s.city, sales_lift DESC;
    */

------4
/*
SELECT
    promo_type,
    SUM(base_price * (quantity_sold_after_promo - quantity_sold_before_promo)) AS incremental_revenue
FROM fact_events
GROUP BY promo_type
ORDER BY incremental_revenue DESC
LIMIT 2; 
*/
-------5
/*
SELECT
    promo_type,
    SUM(quantity_sold_after_promo - quantity_sold_before_promo) AS inc_sold_units
FROM fact_events
GROUP BY promo_type
ORDER BY inc_sold_units ASC
LIMIT 2;
*/
------6
/*
SELECT
    promo_type,
     (quantity_sold_after_promo - quantity_sold_before_promo) * base_price  AS incremental_revenue,
     (quantity_sold_after_promo - quantity_sold_before_promo) AS inc_unit_solds
FROM fact_events
GROUP BY promo_type;
*/
------7
/*
SELECT 
    cost_margin,
    promo_type,
    (quantity_sold_after_promo - quantity_sold_before_promo) AS inc_sold_units,
    (quantity_sold_after_promo - quantity_sold_before_promo * base_price)  AS Incremental_revenue,
    (quantity_sold_after_promo - quantity_sold_before_promo * base_price * cost_margin)  AS Est_profit,
    
CASE 
    WHEN SUM((quantity_sold_after_promo - quantity_sold_before_promo) * base_price) = 0 THEN 0
    ELSE SUM((quantity_sold_after_promo - quantity_sold_before_promo) * base_price * cost_margin) * 1.0 / 
         SUM((quantity_sold_after_promo - quantity_sold_before_promo) * base_price)
END AS Profit_Margin_Per

FROM u131628650_supermart365.fact_events
JOIN u131628650_supermart365.cost_margin
ON fact_events.product_code = cost_margin.product_code

GROUP BY promo_type, cost_margin
ORDER BY Est_profit  DESC;


*/
------8
/*
SELECT 
    p.category, 
    SUM(f.quantity_sold_after_promo - f.quantity_sold_before_promo) AS sales_left
FROM 
    fact_events f
LEFT JOIN 
    dim_products p 
    ON f.product_code = p.product_code
WHERE 
    f.promo_type LIKE '%off%'
GROUP BY 
    p.category
ORDER BY 
    sales_left DESC;

*/
-----9
/*
SELECT 
    p.product_name, 
    e.product_code, 
    e.quantity_sold_before_promo, 
    e.quantity_sold_after_promo,
    (e.quantity_sold_after_promo - e.quantity_sold_before_promo) AS sales_diff,
    ((e.quantity_sold_after_promo - e.quantity_sold_before_promo) / e.quantity_sold_before_promo) * 100 AS sales_percent_diff
FROM 
    fact_events e
JOIN 
    dim_products p ON e.product_code = p.product_code
ORDER BY 
    sales_percent_diff DESC;
    
     */


-----10
 
 SELECT 
    p.category,
    e.promo_type,
    (e.quantity_sold_after_promo - e.quantity_sold_before_promo) AS inc_unit_solds,
    (e.quantity_sold_after_promo - e.quantity_sold_before_promo * e.base_price) AS inc_revenue
FROM 
    fact_events e
JOIN 
    dim_products p ON e.product_code = p.product_code
GROUP BY 
    p.category, e.promo_type
ORDER BY 
    p.category, inc_unit_solds DESC;
    
    