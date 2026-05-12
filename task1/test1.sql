WITH numbers AS (
    SELECT unnest(string_to_array('4,1,2,1,4', ','))::int AS num
)
SELECT num
FROM numbers
GROUP BY num
HAVING COUNT(*) = 1;
