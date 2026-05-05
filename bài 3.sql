create database b3;
use b3;

-- bảng khoa
create table departments (
    dept_id int primary key,
    dept_name varchar(100) not null
);

-- bảng bệnh nhân
create table patients (
    patient_id int primary key,
    full_name varchar(100) not null,
    dept_id int not null,
    foreign key (dept_id) references departments(dept_id)
);

-- bảng hóa đơn
create table invoices (
    invoice_id int primary key,
    patient_id int not null,
    dept_id int not null,
    amount decimal(10,2) not null,
    foreign key (patient_id) references patients(patient_id),
    foreign key (dept_id) references departments(dept_id)
);

-- chèn dữ liệu mẫu
insert into departments values
(1, 'Nội'),
(2, 'Ngoại');

insert into patients values
(1, 'Nguyễn Văn A', 1),
(2, 'Trần Thị B', 1),
(3, 'Lê Văn C', 2);

insert into invoices values
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

-- tạo view báo cáo
create view department_revenue_view as
select
    d.dept_name,
    count(distinct p.patient_id) as total_patients,
    sum(i.amount) as total_revenue
from departments d
join patients p on d.dept_id = p.dept_id
join invoices i on p.patient_id = i.patient_id and d.dept_id = i.dept_id
group by d.dept_id, d.dept_name;

-- kiểm tra kết quả
select * from department_revenue_view;

-- kiểm thử cập nhật trực tiếp trên view
update department_revenue_view
set total_revenue = 9999
where dept_name = 'Nội';