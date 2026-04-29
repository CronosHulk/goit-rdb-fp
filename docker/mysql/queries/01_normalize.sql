USE pandemic;

DROP TABLE IF EXISTS infectious_case_facts;
DROP TABLE IF EXISTS disease_entities;

CREATE TABLE disease_entities (
    entity_id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(255) NOT NULL,
    code VARCHAR(32) NOT NULL,
    UNIQUE KEY uq_disease_entities_entity_code (entity, code)
);

CREATE TABLE infectious_case_facts (
    case_id INT AUTO_INCREMENT PRIMARY KEY,
    entity_id INT NOT NULL,
    `Year` INT NOT NULL,
    Number_yaws DECIMAL(20, 6) NULL,
    polio_cases DECIMAL(20, 6) NULL,
    cases_guinea_worm DECIMAL(20, 6) NULL,
    Number_rabies DECIMAL(20, 6) NULL,
    Number_malaria DECIMAL(20, 6) NULL,
    Number_hiv DECIMAL(20, 6) NULL,
    Number_tuberculosis DECIMAL(20, 6) NULL,
    Number_smallpox DECIMAL(20, 6) NULL,
    Number_cholera_cases DECIMAL(20, 6) NULL,
    CONSTRAINT fk_infectious_case_facts_entity
        FOREIGN KEY (entity_id) REFERENCES disease_entities (entity_id),
    UNIQUE KEY uq_infectious_case_facts_entity_year (entity_id, `Year`)
);

INSERT INTO disease_entities (entity, code)
SELECT DISTINCT
    Entity,
    COALESCE(Code, '') AS code
FROM infectious_cases
ORDER BY
    Entity,
    code;

INSERT INTO infectious_case_facts (
    entity_id,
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
)
SELECT
    de.entity_id,
    CAST(ic.`Year` AS UNSIGNED),
    CAST(NULLIF(TRIM(ic.Number_yaws), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.polio_cases), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.cases_guinea_worm), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_rabies), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_malaria), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_hiv), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_tuberculosis), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_smallpox), '') AS DECIMAL(20, 6)),
    CAST(NULLIF(TRIM(ic.Number_cholera_cases), '') AS DECIMAL(20, 6))
FROM infectious_cases AS ic
INNER JOIN disease_entities AS de
    ON de.entity = ic.Entity
    AND de.code = COALESCE(ic.Code, '')
ORDER BY
    ic.Entity,
    COALESCE(ic.Code, ''),
    CAST(ic.`Year` AS UNSIGNED);
