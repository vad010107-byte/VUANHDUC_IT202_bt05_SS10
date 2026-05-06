SELECT 
    r.room_id,
    r.room_name
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.room_id
);


--  1. NOT IN
-- Dễ viết nhưng nguy hiểm
-- Sai nếu có NULL → có thể trả về 0 kết quả
--  Không nên dùng
--  2. NOT IN + lọc NULL
-- Khắc phục bằng cách loại NULL trong subquery
-- Dùng được nhưng chưa tối ưu
--  3. LEFT JOIN + IS NULL
-- Join bảng Rooms với Bookings
-- Lọc những dòng không có bản ghi tương ứng
--  An toàn, dễ hiểu, dùng phổ biến
--  4. NOT EXISTS
-- Kiểm tra không tồn tại bản ghi liên quan
-- Không bị ảnh hưởng bởi NULL
-- Tốt nhất (chuẩn clean + tối ưu)