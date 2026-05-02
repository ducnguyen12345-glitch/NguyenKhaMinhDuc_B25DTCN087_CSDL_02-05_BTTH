use edu_pro;

select t.full_name as 'Tên GV', count(c.cou_id) as 'Số lượng khóa học'
from courses c
join teachers t on c.tea_id = t.tea_id
group by t.tea_id;

select c.course_name, sum(c.tuition_fee) as 'Tổng doanh thu'
from courses c 
join enrollments e on e.cou_id = c.cou_id
group by c.cou_id;

select s.full_name as 'Tên sinh viên', count(e.cou_id) as 'Số lượng môn học'
from students s
join enrollments e on e.stu_id = s.stu_id
group by s.stu_id
having  count(e.cou_id) >= 3;

select c.course_name, avg(e.score) as 'Điểm tb'
from enrollments e 
join courses c on e.cou_id = c.cou_id
group by c.cou_id
having avg(e.score) < 5.0;