SELECT * from transactions;

SELECT * from transactions WHERE type = 'income';

SELECT * from transactions WHERE type = 'expense';

SELECT * from transactions where amount > 500;

SELECT * from transactions where category_id = 5;

SELECT * from transactions where description LIKE 'achat%';

select * from transactions order by transaction_date desc;

select * from transactions order by transaction_date asc;

select * from transactions order by amount asc;

select * from transactions order by amount desc;

select * from transactions order by amount desc limit 5;

select * from transactions order by transaction_date desc limit 10;

select sum(amount) as total from transactions where type = 'income';

select sum(amount) as total from transactions where type = 'expense';

select sum(amount) as total from transactions;

select count(*) as nombre_transactions from transactions;

select avg(amount) as moyenne
from transactions
where
    type = 'expense';

select max(amount) as maximun_expense
from transactions
where
    type = 'expense';

select min(amount) as minmun_DH
from transactions
where
    type = 'expense';

select sum(amount) as total_octobre
from transactions
where
    transaction_date >= 2026 -10 -01
    and transaction_date > 2026 -11 -01
    and type = 'expense';

select *
from transactions
where
    transaction_date between '2026-10-01' and '2026-11-01';

select sum(amount) as total_novmeber
from transactions
where
    transaction_date between '2026-11-01' and '2026-11-30'
    and type = 'income';

SELECT (
        select sum(amount) as total
        from transactions
        where
            type = 'income'
    ) - (
        select sum(amount) as total
        from transactions
        where
            type = 'expense'
    ) AS solde_actuel;

--==============================================Bounus=====

--=================================JOIN et relations entre les tables=============

select *
from transactions
    inner join categories on transactions.category_id = categories.id;

SELECT categories.name
from categories
    LEFT JOIN transactions on categories.id = transactions.category_id
WHERE
    categories.id != transactions.category_id;

SELECT MONTH(transaction_date) as month_date, sum(amount) as total

--===========================================Agrégation et calculs

SELECT categories.id, categories.name, SUM(transactions.amount) as total
FROM categories
    join transactions on categories.id = transactions.category_id
WHERE
    transactions.type = 'expense'
GROUP BY
    categories.id,
    categories.name;

SELECT categories.id, categories.name, SUM(transactions.amount) as total
FROM categories
    join transactions on categories.id = transactions.category_id
WHERE
    transactions.type = 'income'
GROUP BY
    categories.id,
    categories.name;

SELECT categories.id, categories.name, SUM(transactions.amount) as total
FROM categories
    join transactions on categories.id = transactions.category_id
WHERE
    transactions.type = 'expense'
    AND transactions.amount > 1000
GROUP BY
    categories.name;

--========================== Analyses avancées===========
--identifier le mois qui possède le montant total des dépenses le plus élevé

SELECT MONTH(transaction_date) as mois from transactions