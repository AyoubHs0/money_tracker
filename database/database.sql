-- //creation de base de donner 

CREATE DATABASE money_tracker;
USE money_tracker;


-- #creations les deux tablaus
-- tablau 1 category;
CREATE TABLE categories(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    name varchar(100) not null,
    description text
);
-- tablau 2 transaction
CREATE TABLE transactions(
    id int AUTO_INCREMENT PRIMARY key,
    amount decimal(9,2) not null check(amount > 0),
    description text not null,
    type enum('income','expense') not null,
    transaction_date date not null,
    categories_id INT not null,
    FOREIGN KEY (categories_id) REFERENCES categories(id)
);


--insertion et manipulation des donnés
INSERT INTO categories(name,description)
VALUES 
('Alimentation', 'Dépenses alimentaires et courses'),
('Transport', 'Dépenses de transport'),
('Logement', 'Dépenses de logement et de loyer'),
('Santé', 'Dépenses médicales et de santé'),
('Salaire', 'Revenu mensuel du salaire'),
('Loisirs', 'Dépenses de divertissement et de loisirs');
INSERT INTO transactions
(amount, description, type, transaction_date, category_id)
VALUES
(150, 'Achat nourriture', 'expense', '2026-10-02', 1),
(5000, 'Salaire octobre', 'income', '2026-10-01', 5),
(30, 'Transport bus', 'expense', '2026-10-03', 2),
(1200, 'Paiement loyer', 'expense', '2026-10-05', 3),
(85, 'Achat medicaments', 'expense', '2026-10-08', 4),
(100, 'Sortie cinema', 'expense', '2026-10-12', 6),
(250, 'Courses alimentaires', 'expense', '2026-10-15', 1),
(5000, 'Salaire novembre', 'income', '2026-11-01', 5),
(60, 'Taxi', 'expense', '2026-11-02', 2),
(1200, 'Paiement loyer', 'expense', '2026-11-05', 3),
(200, 'Consultation medicale', 'expense', '2026-11-07', 4),
(450, 'Achat vetements', 'expense', '2026-11-10', 6),
(90, 'Achat legumes', 'expense', '2026-11-12', 1),
(3500, 'Achat ordinateur', 'expense', '2026-11-15', 6),
(120, 'Transport train', 'expense', '2026-11-18', 2),
(5000, 'Salaire decembre', 'income', '2026-12-01', 5),
(300, 'Achat supermarche', 'expense', '2026-12-02', 1),
(1200, 'Paiement loyer', 'expense', '2026-12-05', 3),
(150, 'Achat medicaments', 'expense', '2026-12-07', 4),
(180, 'Restaurant', 'expense', '2026-12-09', 6),
(75, 'Transport taxi', 'expense', '2026-12-10', 2),
(220, 'Achat nourriture', 'expense', '2026-12-11', 1),
(800, 'Reparation voiture', 'expense', '2026-12-12', 2),
(600, 'Achat vetements', 'expense', '2026-12-13', 6),
(100, 'Consultation medecin', 'expense', '2026-12-14', 4),
(350, 'Courses alimentaires', 'expense', '2026-12-15', 1),
(1200, 'Paiement loyer', 'expense', '2026-12-16', 3),
(40, 'Transport bus', 'expense', '2026-12-17', 2),
(175, 'Achat produits alimentaires', 'expense', '2026-12-18', 1),
(250, 'Achat cadeau', 'expense', '2026-12-19', 6);


--modification sur un transaction;
update transactions
SET amount = 150.05,transaction_date='2026-10-13'
where id=66;

delete from transactions
where id=73;

SELECT * from transactions;

SELECT * from transactions WHERE type='income';

SELECT * from transactions WHERE type='expense';

SELECT * from transactions where amount > 500;



