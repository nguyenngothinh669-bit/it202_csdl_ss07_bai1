/*
1. PHÂN TÍCH LỖI (ANALYSIS):
   - Bản chất toán học: Toán tử "=" là toán tử so sánh đơn trị (Scalar Operator).
     Nó chỉ chấp nhận vế phải là MỘT giá trị duy nhất.
   - Nguyên nhân sập hệ thống: 
     + Khi ông A (instructor_id = 5) chỉ có 1 khóa học, Subquery trả về 1 dòng 
       => Phép so sánh "=" chạy đúng.
     + Khi ông A có từ 2 khóa học trở lên với các mức giá khác nhau, Subquery 
       trả về một danh sách (tập hợp). Toán tử "=" không thể so sánh 1 giá trị 
       với 1 tập hợp cùng lúc => Lỗi "Subquery returns more than 1 row".

2. GIẢI PHÁP (SOLUTION):
   - Thay thế toán tử "=" bằng toán tử "IN".
   - Toán tử "IN" cho phép so sánh một giá trị với một danh sách giá trị trả về 
     từ Subquery, đảm bảo code chạy đúng dù ông A có bao nhiêu khóa học.
=========================================================================
*/

-- THỰC THI (IMPLEMENTATION)
SELECT title, price
FROM 
    Courses
WHERE 
    price IN (
        SELECT DISTINCT price 
        FROM Courses 
        WHERE instructor_id = 5
    );

-- sua toan tu logic = -> IN va Thêm DISTINCT trong Subquery để tối ưu hiệu suất lọc giá trùng lặp.