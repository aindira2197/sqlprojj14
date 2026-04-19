CREATE TABLE p4 (id INT, name VARCHAR(50));
CREATE TABLE s4 (id INT, product_id INT, amount INT);

INSERT INTO p4 VALUES (1,'A'),(2,'B');
INSERT INTO s4 VALUES (1,1,400),(2,1,300),(3,2,100);

SELECT p.name, SUM(s.amount)
FROM p4 p
JOIN s4 s ON p.id = s.product_id
GROUP BY p.name
HAVING SUM(s.amount) > 600;
