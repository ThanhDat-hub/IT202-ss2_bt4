-- có 2 giải pháp: Giải pháp 1: Sửa trực tiếp cột
ALTER TABLE users 
MODIFY phone VARCHAR(15);
-- Giải pháp 2: Thêm cột mới rồi chuyển dữ liệu
ALTER TABLE users ADD phone_new VARCHAR(15);

UPDATE users SET phone_new = phone;

ALTER TABLE users DROP COLUMN phone;

ALTER TABLE users CHANGE phone_new phone VARCHAR(15);

-- So sánh
-- Tiêu chí	   Giải pháp 1	                Giải pháp 2
-- Đơn giản	    Rất nhanh	               Nhiều bước
-- Downtime	  Có thể lock bảng lớn          Giảm rủi ro
--            (2 triệu record)	 
-- An toàn dữ liệu	 Rủi ro nếu lỗi	       An toàn hơn
-- Ảnh hưởng hệ thống Dễ làm chậm / sập	   Ít ảnh hưởng hơn

-- Chọn giải pháp

-- Chọn Giải pháp 2 (an toàn cho hệ thống đang chạy)
