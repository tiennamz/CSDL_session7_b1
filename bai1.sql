USE sql_session7;
SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

-- code trên lỗi ở toán tử =,  do lúc đầu chỉ có 1 khóa học nên code vẫn chạy bthuong, nhưng khi thêm 2 khóa học nữa thì sql lại k biết nên lấy khóa nào để giảm giá

-- sửa 
SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);