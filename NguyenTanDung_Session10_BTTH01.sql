create database homework_ss10;

use homework_ss10;

-- Bước 1: Đo lường hiệu năng ban đầu (Trước khi có Index)
-- Chạy lệnh sau trong MySQL Workbench:
explain analyze
select * from customers
where city = 'Nantes' and contactLastName = 'Labrune';
-- Ghi lại kết quả: Nhìn vào tab Output, ghi lại:
-- Giá trị cost (ví dụ: cost=0.35..25.00)
-- actual time (ví dụ: actual time=0.123..0.456)
-- Kiểm tra xem có chữ "Table scan" không -> đây là dấu hiệu chưa có index

-- Bước 2: Tạo chỉ mục đơn (Single Index) cho cột city
create index idx_city on customers(city);

-- Bước 3: Tạo chỉ mục phức hợp (Composite Index)
-- Tạo index kết hợp cả 2 cột city và contactLastName:
create index idx_customer_search on customers(city, contactLastName);
-- Lưu ý: Thứ tự cột trong composite index quan trọng! Đặt cột lọc nhiều nhất (city) trước.

-- Bước 4: Kiểm tra và So sánh hiệu năng
-- Chạy lại lệnh explain analyze ở Bước 1:
explain analyze
select * from customers
where city = 'Nantes' and contactLastName = 'Labrune';
-- So sánh:
-- Tiêu chí 				Trước Index				Sau Index
-- Loại scan				Table scan				Index lookup
-- Cost						(ghi giá trị cũ)		(ghi giá trị mới)	
-- Actual time				(ghi giá trị cũ)		(ghi giá trị mới)
-- Nếu thấy "Index lookup" thay vì "Table scan" -> index đã hoạt động!

-- Bước 5: Dọn dẹp hệ thống
-- Xóa các chỉ mục đã tạo để đưa bảng về trạng thái ban đầu:
drop index idx_customer_search on customers;
drop index idx_city on customers;