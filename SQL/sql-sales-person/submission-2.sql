-- Write your query bel
SELECT name FROM sales_person where sales_id NOT IN (
    SELECT o.sales_id FROM orders o JOIN company c ON o.com_id = c.com_id WHERE c.name = 'CRIMSON'
);