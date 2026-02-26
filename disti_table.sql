-------------------
-- roundrobin table
-------------------
CREATE TABLE roundt
(
    id INT,
    name VARCHAR(1000),
    salary INT
)
WITH
(
    DISTRIBUTION = ROUND_ROBIN
);

INSERT INTO roundt
VALUES
(1,'Alice',50000);

INSERT INTO roundt
VALUES
(1,'BOB',50000);

INSERT INTO roundt
VALUES
(1,'CHARLIE',54000);

INSERT INTO roundt
VALUES
(1,'DON',60000);

SELECT * FROM roundt;
-------------------
-- REPLICATE table
-------------------
CREATE SCHEMA gold;

CREATE TABLE gold.dim_product
(
    dimkey_prod INT,
    prod_id INT,
    prod_name VARCHAR(1000)
)
WITH
(
    DISTRIBUTION = REPLICATE
);
-------------------
-- Hash table
-------------------
CREATE TABLE gold.facttable
(
    dimkey_prod INT,
    revenue INT,
    cost INT
)
WITH
(
    DISTRIBUTION = HASH(dimkey_prod)
)


