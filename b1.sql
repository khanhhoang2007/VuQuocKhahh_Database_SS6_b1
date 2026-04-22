-- 1. phân tích lỗi (execution order)
-- câu sql sai ở đoạn:

    where status = 'completed' and sum(total_price) > 0  
   --  vấn đề cốt lõi  

-- trong sql, thứ tự thực thi logic không phải từ trên xuống dưới như cách viết, mà theo pipeline:

from
where
group by
having
select
order by

sai ở:
sum(total_price) là hàm tổng hợp (aggregate function)
các hàm aggregate chỉ được tính sau khi group by hoàn tất
nhưng where lại chạy trước group by

=> nghĩa là tại thời điểm where chạy:

-- chưa tồn tại kết quả sum(total_price)
-- database engine không thể truy cập doanh thu theo city

-- kết luận lỗi
-- không thể dùng sum() trong where
-- điều kiện trên dữ liệu đã nhóm phải đặt trong having

-- 2. câu sql đúng

select city, sum(total_price) as revenue
from bookings
where status = 'completed'
group by city
having sum(total_price) > 0;

-- 3. logic đúng

where status = 'completed' => lọc dữ liệu trước khi gom nhóm
group by city => gom dữ liệu theo từng thành phố
sum(total_price) => tính tổng doanh thu theo city
having sum(total_price) > 0 => lọc các nhóm sau khi đã tổng hợp