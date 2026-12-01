-- Write your query below
with rankedexams as (
    select student_id,
    exam_id,
    score,
    ROW_NUMBER() over (partition by student_id order by score desc, exam_id asc) as rn from exam_results
)
select student_id, exam_id, score from rankedexams where rn = 1 order by student_id asc;