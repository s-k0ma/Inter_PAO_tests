WITH ranked_sessions AS (
    SELECT 
        ctid,
        ROW_NUMBER() OVER (
            PARTITION BY session_id, created_ts, ended_ts, from_addr, status 
            ORDER BY ctid
        ) as rn
    FROM TBL_SESSIONS
)
DELETE FROM TBL_SESSIONS t
USING ranked_sessions r
WHERE t.ctid = r.ctid 
  AND r.rn > 1;
