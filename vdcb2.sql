-- logic
-- Vì khi lựa chọn nhóm các id chung nhưng khi lấy được MIN thì
-- không thể biết được tên phòng mà mình muốn chọn
-- => Từ đó gây lỗi Hoặc sẽ trả tên phòng đầu tiền xuất hiện trong bảng


create database bai2;

use bai2;

create table rooms(
	roomId int primary key auto_increment,
    hotelId int not null,
    roomName varchar(50) not null,
    price_per_night float not null
);

INSERT INTO rooms (hotelId, roomName, price_per_night) VALUES
(1, 'Standard', 800000),
(1, 'Deluxe', 1200000),
(1, 'Suite', 2000000),
(2, 'Standard', 500000),
(2, 'Deluxe', 900000),
(3, 'Single', 300000),
(3, 'Double', 600000),
(3, 'VIP', 1500000),
(4, 'Economy', 250000),
(4, 'Standard', 400000);

select hotelId, min(price_per_night) gia_moi_dem
from rooms
group by hotelId;