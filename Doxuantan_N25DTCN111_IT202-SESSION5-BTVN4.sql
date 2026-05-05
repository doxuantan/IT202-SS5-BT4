
/* Giải pháp 1: Sử dụng liên tiếp toán tử = và OR */
SELECT * FROM Orders
WHERE reason = 'KHACH_HUY' 
   OR reason = 'QUAN_DONG_CUA' 
   OR reason = 'KHONG_CO_TAI_XE' 
   OR reason = 'BOM_HANG';
/*Giải pháp 2: Sử dụng toán tử tập hợp IN*/

SELECT * FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

/*  Bảng so sánh Ưu điểm & Nhược điểm
Tiêu chí
Giải pháp 1 (OR)
Giải pháp 2 (IN)
Mức độ code sạch
Rườm rà, lặp lại tên cột nhiều lần gây rối mắt.Rất sạch sẽ, ngắn gọn và dễ đọc.
Khả năng mở rộng
Kém. 
Nếu lọc 20 nguyên nhân, câu lệnh sẽ cực kỳ dài và dễ sai sót khi copy-paste.

Tốt.
 Chỉ cần thêm các từ khóa vào trong ngoặc đơn, cấu trúc câu lệnh không đổi.
 Hiệu năng biên dịch
 SQL Engine phải phân tích từng biểu thức logic một
 Tốc độ phân tích nhanh hơn vì Engine chỉ cần so khớp giá trị trong một tập hợp có sẵn. 
 
 
 3. Xử lý bẫy & Chốt code
Xử lý lỗi mạng (Mảng rỗng):
Nếu mảng gửi xuống bị rỗng, câu lệnh SQL sẽ trở thành WHERE reason IN (), dẫn đến lỗi Syntax Error (lỗi cú pháp). Để chặn lỗi này ở tầng Backend, bạn nên áp dụng đoạn logic sau:

Logic Backend (Javascript/Node.js ví dụ):

IF (danh sách nguyên nhân là null HOẶC độ dài mảng length == 0):

Trả về kết quả rỗng luôn (vì không có nguyên nhân nào thì chắc chắn không có đơn hàng nào thỏa mãn).

KHÔNG gọi xuống Database để tiết kiệm tài nguyên.

ELSE: Thực thi câu lệnh SQL như bình thường.
 
 
 */
 
 -- TRUY VẤN
 /* 
Sử dụng toán tử IN để tối ưu hiệu năng và giúp code sạch sẽ hơn.
Đã kiểm tra logic mảng đầu vào tại Backend trước khi thực thi.
*/
SELECT order_id, customer_name, reason, created_at
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC; -- Luôn ưu tiên xem đơn mới nhất trước