create database vandungchuyensau;
use vandungchuyensau;

create table booking(
    booking_rooms int,
    user_id int,
    status varchar(15)
);

INSERT INTO booking VALUES
(1, 1, 'CONFIRMED'),
(2, 1, 'CANCELLED'),
(3, 1, 'CANCELLED'),
(4, 1, 'CANCELLED'),
(5, 1, 'CANCELLED'),
(6, 1, 'CANCELLED'),
(7, 1, 'CANCELLED'),
(8, 1, 'CONFIRMED'),
(9, 1, 'CONFIRMED'),
(10, 1, 'CONFIRMED');

INSERT INTO booking VALUES
(11, 2, 'CANCELLED'),
(12, 2, 'CANCELLED'),
(13, 2, 'CANCELLED'),
(14, 2, 'CANCELLED'),
(15, 2, 'CANCELLED'),
(16, 2, 'CONFIRMED'),
(17, 2, 'CONFIRMED'),
(18, 2, 'CONFIRMED');


INSERT INTO booking VALUES
(19, 3, 'CANCELLED'),
(20, 3, 'CANCELLED'),
(21, 3, 'CANCELLED'),
(22, 3, 'CANCELLED'),
(23, 3, 'CANCELLED'),
(24, 3, 'CONFIRMED'),
(25, 3, 'CONFIRMED'),
(26, 3, 'CONFIRMED'),
(27, 3, 'CONFIRMED'),
(28, 3, 'CONFIRMED');


INSERT INTO booking VALUES
(29, 4, 'CANCELLED'),
(30, 4, 'CANCELLED'),
(31, 4, 'CANCELLED'),
(32, 4, 'CANCELLED'),
(33, 4, 'CANCELLED'),
(34, 4, 'CANCELLED'),
(35, 4, 'CONFIRMED'),
(36, 4, 'CONFIRMED'),
(37, 4, 'CONFIRMED'),
(38, 4, 'CONFIRMED'),
(39, 4, 'CONFIRMED');

-- Dùng CASE WHEN để biến các dòng CANCELLED thành 1, còn lại 0 , rồi áp dụng SUM() nhờ đó hàm chỉ cộng các dòng thỏa điều kiện trong mỗi user_id.

select user_id 
from booking
group by user_id
having count(*) >= 10 
and sum(case when status = 'CANCELLED' then 1 else 0 end) > 5;