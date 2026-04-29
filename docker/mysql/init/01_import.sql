CREATE SCHEMA IF NOT EXISTS pandemic;
USE pandemic;

DROP TABLE IF EXISTS infectious_cases;

CREATE TABLE infectious_cases (
    Entity VARCHAR(255),
    Code VARCHAR(32),
    `Year` VARCHAR(8),
    Number_yaws VARCHAR(64),
    polio_cases VARCHAR(64),
    cases_guinea_worm VARCHAR(64),
    Number_rabies VARCHAR(64),
    Number_malaria VARCHAR(64),
    Number_hiv VARCHAR(64),
    Number_tuberculosis VARCHAR(64),
    Number_smallpox VARCHAR(64),
    Number_cholera_cases VARCHAR(64)
);

LOAD DATA INFILE '/var/lib/mysql-files/infectious_cases.csv'
INTO TABLE infectious_cases
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    Entity,
    Code,
    `Year`,
    Number_yaws,
    polio_cases,
    cases_guinea_worm,
    Number_rabies,
    Number_malaria,
    Number_hiv,
    Number_tuberculosis,
    Number_smallpox,
    Number_cholera_cases
);
