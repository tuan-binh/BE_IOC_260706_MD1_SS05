-- chủ đề bệnh viện
create database hospital;

-- patient (bệnh nhân) - (id, name, age)
-- 1
create table patient
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(255),
    age  INT
);
-- N
-- prescription (đơn thuốc) - (id, patient_id, total_price, created_at)
-- 1
create table prescription
(
    id          SERIAL PRIMARY KEY,
    patient_id  INT,
    total_price NUMERIC(10, 2),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- N
-- prescription_detail (chi tiết đơn thuốc) - (id, prescription_id, medicine_id, quantity )
-- N
create table prescription_detail
(
    id              SERIAL PRIMARY KEY,
    prescription_id INT,
    medicine_id     INT,
    quantity        INT
);

-- 1
-- medicine (thuốc) - (id, name, price, stock)
create table medicine
(
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(255),
    price NUMERIC(10, 2),
    stock INT
);

alter table prescription
    add constraint fk_pre_pat foreign key (patient_id) references patient (id);

alter table prescription_detail
    add constraint fk_detail_pre foreign key (prescription_id) references prescription (id);

alter table prescription_detail
    add constraint fk_detail_medicine foreign key (medicine_id) references medicine (id);

insert into patient (name, age)
VALUES ('Nguyễn Văn A', 18),
       ('Trần Văn B', 18),
       ('Nguyễn Thị C', 18),
       ('Phạm Văn D', 18),
       ('Lê Văn E', 18);

-- ALIAS
select p.name AS "Họ và tên", p.age AS "Tuổi"
from patient AS p;

-- JOIN
-- 1. INNER JOIN - có thể viết tắt thành JOIN
select p.name, ps.total_price
from patient AS p
         join prescription AS ps on p.id = ps.patient_id;

-- 2. LEFT JOIN
select p.name, ps.total_price
from patient AS p
         left join prescription AS ps on p.id = ps.patient_id;

-- 3. RIGHT JOIN
select p.name, ps.total_price
from patient AS p
         right join prescription AS ps on p.id = ps.patient_id;

-->
select p.name, m.name
from patient p
         join prescription ps on p.id = ps.patient_id
         join prescription_detail pd on ps.id = pd.prescription_id
         join medicine m on pd.medicine_id = m.id;

-- GROUP BY

-- tính tổng số tiền của từng người dùng

select p.id,p.name, SUM(ps.total_price)
from patient p
         join prescription ps on p.id = ps.patient_id
         group by p.id;

-- đếm số lượng đơn của từng người - count()

select p.id,p.name, COUNT(ps.id) AS "Tổng số lượng đơn hàng"
from patient p
         join prescription ps on p.id = ps.patient_id
group by p.id;

-- số tiền trung bình của từng người phải chi cho mua thuốc
select p.id,p.name, AVG(ps.total_price)
from patient p
         join prescription ps on p.id = ps.patient_id
group by p.id;

-- chỉ lấy những người dùng có tổng tiền chi mua thuốc mà phải lớn hơn 500000
select p.id,p.name, SUM(ps.total_price)
from patient p
         join prescription ps on p.id = ps.patient_id
group by p.id having SUM(ps.total_price) > 500000;

-- tìm ra những bệnh nhận nào chưa mua đơn thuốc nào
-- 2 vấn đề:
-- 1. tìm ra những người dùng nào đã mua
select distinct patient_id from prescription;
-- 2. lấy ra tất người dùng mà ko nằm trong danh sách đã mua
select * from patient where id not in (select distinct patient_id from prescription);