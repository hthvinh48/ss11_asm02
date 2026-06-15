-- tạo bảng accounts
create table accounts (
    account_id serial primary key,
    owner_name varchar(100),
    balance numeric(10,2)
);

-- dữ liệu mẫu
insert into accounts (owner_name, balance)
values
('A', 500.00),
('B', 300.00);

-- giao dịch chuyển tiền thành công
begin;

update accounts
set balance = balance - 100
where owner_name = 'A';

update accounts
set balance = balance + 100
where owner_name = 'B';

commit;

-- kiểm tra số dư
select * from accounts;

-- mô phỏng lỗi và rollback
begin;

update accounts
set balance = balance - 100
where owner_name = 'A';

-- tài khoản nhận không tồn tại
update accounts
set balance = balance + 100
where account_id = 99;

rollback;

-- kiểm tra lại số dư
select * from accounts;