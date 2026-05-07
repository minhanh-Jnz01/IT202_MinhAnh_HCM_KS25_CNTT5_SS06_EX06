-- Users
--    ↓
-- JOIN Bookings
--    ↓
-- JOIN Hotels
--    ↓
-- WHERE lọc đơn COMPLETED
--    ↓
-- GROUP BY user_id + star_rating
--    ↓
-- SUM(total_price)
--    ↓
-- HAVING > 50 triệu

-- GROUP BY theo user_id và star_rating
-- để tách riêng chi tiêu của khách theo từng hạng sao
-- tránh gộp chung dữ liệu 4 sao và 5 sao

-- Nên xử lý ở WHERE vì đây là bước lọc sớm dữ liệu rác (total_price < 0).
-- Cách này giúp Database giảm dữ liệu trước khi GROUP BY, tiết kiệm RAM và CPU.
-- Nếu dùng HAVING, hệ thống vẫn phải tính toán dữ liệu âm rồi mới loại bỏ nên sẽ chậm hơn.

SELECT 
    u.full_name,
    h.star_rating,
    SUM(b.total_price) AS total_spending
FROM Users u
JOIN Bookings b
ON u.user_id = b.user_id
JOIN Hotels h
ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
AND b.total_price > 0
GROUP BY 
    u.user_id,
    u.full_name,
    h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    total_spending DESC;