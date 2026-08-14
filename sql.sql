SELECT
    order_no,
    payment_status,
    toyyibpay_bill_code,
    toyyibpay_reference
FROM orders
WHERE order_no = 'KD-00047';