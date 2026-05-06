
/* 
   - Từ khóa sử dụng: CASE WHEN.
   - Giải thích: Trong SQL, để chủ động rẽ nhánh logic và tự tạo một cột ảo (computed column) 
     ngay trong quá trình SELECT mà không làm thay đổi cấu trúc bảng vật lý, 
     ta sử dụng biểu thức CASE. 
   - Biểu thức này hoạt động giống như cấu trúc IF-ELSE trong các ngôn ngữ lập trình, 
     cho phép kiểm tra từng điều kiện và trả về giá trị tương ứng cho cột 'Xep_Hang'.
*/

/* 
   - Vấn đề: Cột 'total_orders' có thể mang giá trị NULL cho khách hàng mới, 
     khiến các phép so sánh toán học (> 500, < 100) có thể trả về kết quả không xác định.
   - Luồng bất dữ liệu NULL của tôi:
     1. Ưu tiên kiểm tra NULL trước nhất trong khối CASE WHEN.
     2. Sử dụng hàm COALESCE(total_orders, 0) để tạm thời coi NULL là 0 đơn hàng 
        trước khi so sánh.
     3. Phân loại nhóm này vào hạng 'Bạc' (vì 0 < 100) để đảm bảo không ai 
        bị bỏ sót hoặc gây lỗi báo cáo.
*/
SELECT 
    user_name AS Ten_Khach_Hang,
    total_orders,
    CASE 
        -- Xử lý trường hợp bẫy dữ liệu NULL hoặc khách hàng mới chưa có đơn
        WHEN total_orders IS NULL THEN 'Bạc'
        
        -- Nghiệp vụ rẽ nhánh hạng Kim Cương
        WHEN total_orders > 500 THEN 'Kim Cương'
        
        -- Nghiệp vụ rẽ nhánh hạng Vàng
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        
        -- Các trường hợp còn lại (dưới 100 đơn)
        ELSE 'Bạc'
    END AS Xep_Hang
FROM 
    Users;

/*
   - Cột 'Xep_Hang' là cột ảo, giúp đội Marketing có thể sử dụng ngay kết quả 
     này để xuất file Excel hoặc nạp vào công cụ gửi Email tự động.
   - Việc đặt điều kiện IS NULL lên đầu giúp câu lệnh an toàn tuyệt đối với 
     dữ liệu dị biệt trong hệ thống.
*/
