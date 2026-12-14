CREATE TABLE IF NOT EXISTS customer_conversion AS 
WITH  stages_count as(
SELECT 
     COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END ) as view_count,
     COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END ) as cart_count,
     COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END ) as checkout_count,
     COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) as payment_count,
     COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END ) as purchase_count
FROM user_events
)
    SELECT 
           view_count,
           cart_count,
    ROUND(cart_count*100/ view_count) as conversion_1,
    checkout_count,
    ROUND(checkout_count * 100/cart_count) as conversion_2,
    payment_count,
    ROUND(payment_count * 100 / checkout_count) as conversion_3,
    purchase_count,
    ROUND(purchase_count* 100 / payment_count) as conversion_4,
    ROUND(purchase_count*100/ view_count) as conversion_final

    FROM stages_count;