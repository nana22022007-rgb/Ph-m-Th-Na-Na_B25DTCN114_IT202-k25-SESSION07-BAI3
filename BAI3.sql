SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT p.student_id
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);