-- trong trường hợp này bạn B thắng khi sử dụng EXISTS vì EXISTS sẽ dừng ngay khi tìm được đối tượng cần thiết
-- ví dụ như khi đi tìm 1 cuốn sách trên kệ:
-- NOT IN: sẽ phải lấy hết sách trên kệ xuống đặt lên bàn rồi mới xem có cuốn sách cần tìm hay không
--  -> không nên sử dụng NOT IN vì rất dễ gây hao tốn tài nguyên
-- EXISTS: chỉ cần đi dọc từng kệ sách dò và sẽ dừng lại ngay khi đã tìm thấy cuốn sách
--  -> sử dụng cho hệ thống lớn vì hiểu quả nhanh, an toàn và không hao tốn nhiều tài nguyên

-- code sử dụng kĩ thuật NOT EXISTS

 create database bt3_ss7_db;
 use bt3_ss7_db;
 
 create table students (
    id int primary key auto_increment,
    fullname varchar(100),
    email varchar(100) unique,
    created_at datetime default current_timestamp
);

create table payments (
    id int primary key auto_increment,
    student_id int,
    amount decimal(15, 2),
    payment_date datetime,
    foreign key (student_id) references students(id)
);

insert into students (fullname, email) values
('nguyen van a', 'vana@gmail.com'),
('tran thi b', 'thib@gmail.com'),
('le van c', 'vanc@gmail.com'),
('pham minh d', 'minhd@gmail.com'),
('hoang thi e', 'thie@gmail.com');

insert into payments (student_id, amount, payment_date) values
(1, 2000000, '2024-02-15 10:00:00'),
(2, 5000000, '2023-12-20 14:30:00'),
(5, 3500000, '2024-01-10 09:15:00'),
(1, 1500000, '2024-03-05 16:00:00');

select s.email from students s
where not exists (
	select p.student_id from payments p
    where p.student_id = s.id and year (p.payment_date) = 2024
);

