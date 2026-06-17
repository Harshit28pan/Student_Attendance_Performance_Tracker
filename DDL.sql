USE student_attendance_performance_tracker;

ALTER TABLE result 
ADD CONSTRAINT uq_result
UNIQUE(student_id , exam_id);

select student_id , exam_id , count(*) as duplicate_entry
from result
group by student_id , exam_id
having count(*) > 1;

select * from result where student_id =1 and exam_id = 1;
delete from result where result_id in(17,18,20,22);

ALTER TABLE attendance 
ADD CONSTRAINT uq_attendance
UNIQUE(student_id ,course_id , attendance_date);