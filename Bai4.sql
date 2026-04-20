/*
* So sánh hai đề xuất 
- Đề xuất 1  : Sử dụng liên tiếp các toán tử = kết hợp với logic OR.
+ mức độ code : kém ( câu lệnh dài dòng , lặp đi lặp lại ) 
+ hiệu năng : kém ( vì hệ thống xử lý từng luồng logic riêng lẻ ) 
+ khả năng mả rộng : khó ( vì đonạ code dài , dễ sai sót )
- Đề xuất 2 : Sử dụng toán tử tập hợp IN (...).
+ mức độ code : tốt ( code ngắn gọn )
+ hiệu năng : dễ ( chỉ cần thêm giá trị mới )
+ khả năng mở rộng : tốt ( dữ liệu đưcọ tối ưu trong một một danh sách in )

* logic code backend : 
- dùng leght để tính được độ dài . Nếu độ dài bằng 0 ( reasons.length == 0 ) thì trả về mảng rỗng ở backend luôn không cần xuống sql hoặc hiển
thị ra thông báo lỗi
+ hoặc khi ở backend nếu độ dài băng 0 thì thay thể thành mảng trống , khi xuống mql thêm ràng buộc not null
*/
-- Thực hành code 
drop table Orders;
create table Orders(
	order_id int primary key auto_increment,
	customer_name varchar(100) not null ,
	cancel_reason varchar(100) not null ,
	created_at date not null
);

insert into Orders ( customer_name , cancel_reason , created_at )
value
	('Nhân viên 1','KHACH_HUY','2026-02-16'),
	('Nhân viên 2','QUAN_DONG_CUA','2026-02-16'),
	('Nhân viên 3','KHONG_CO_TAI_XE','2026-02-16'),
	('Nhân viên 4','BOM_HANG','2026-02-16'),
	('Nhân viên 5','KHACH_LAY','2026-02-16');

select * from Orders 
where cancel_reason in ('KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG')
order by created_at desc