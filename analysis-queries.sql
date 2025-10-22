-- 1. Ortalama çözüm süresi (saat cinsinden)
SELECT AVG(TIMESTAMPDIFF(HOUR, created_at, resolved_at)) AS avg_resolution_hours
FROM complaints
WHERE resolved_at IS NOT NULL;

-- 2. En çok şikayet alan departman
SELECT department, COUNT(*) AS complaint_count
FROM complaints
GROUP BY department
ORDER BY complaint_count DESC
LIMIT 1;

-- 3. Memnuniyet oranı (% olarak)
SELECT 
    ROUND(
        AVG(CASE WHEN satisfaction_rating >= 4 THEN 1 ELSE 0 END) * 100, 2
    ) AS satisfaction_percentage
FROM complaints
WHERE satisfaction_rating IS NOT NULL;