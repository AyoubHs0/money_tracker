-- //creation de base de donner

CREATE DATABASE money_tracker;

USE money_tracker;

-- #creations les deux tablaus
-- tablau 1 category;
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name varchar(100) not null,
    description text
);
-- tablau 2 transaction
CREATE TABLE transactions (
    id int AUTO_INCREMENT PRIMARY key,
    amount decimal(9, 2) not null check (amount > 0),
    description text not null,
    type enum('income', 'expense') not null,
    transaction_date date not null,
    categories_id INT not null,
    FOREIGN key (categories_id) REFERENCES categories (id)
);