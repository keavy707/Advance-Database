-- Ocay, Andrea Keavy C.

-- create table
CREATE TABLE post_code (
  postalID INTEGER PRIMARY KEY,
  region TEXT NOT NULL,
  country TEXT NOT NULL,
  ticket_price NUMERIC(10,2) NOT NULL 
);

CREATE TABLE audit_log(
  log_id SERIAL PRIMARY KEY,
  action_time TIMESTAMP DEFAULT now(),
  action TEXT,
  region TEXT  
);


-- trigger function
CREATE OR REPLACE FUNCTION log_region_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  INSERT INTO audit_log(action, region) VALUES ('NEW', NEW.region);
  RETURN NEW;
END;
$$;


CREATE TRIGGER after_region_insert
AFTER INSERT ON post_code
FOR EACH row
EXECUTE FUNCTION log_region_insert();


-- stored procedure
CREATE OR REPLACE PROCEDURE post_code(
  postalID INTEGER,
  region TEXT,
  country TEXT,
  ticket_price NUMERIC(10,2)
)
LANGUAGE plpgsql
AS $$
DECLARE
  var1 text:= 'entry'; 
BEGIN
  RAISE NOTICE 'post_code created %', var1; 
  INSERT INTO post_code VALUES(postalID, region, country,ticket_price);
END;
$$;


-- function 
CREATE OR REPLACE FUNCTION convert_to_peso(a NUMERIC(10,2))
RETURNS NUMERIC(10,2)
LANGUAGE plpgsql
AS $$
BEGIN
  RETURN a * 58;
END;
$$;


-- call
CALL post_code (2037, 'Montezillon', 'Switzerland', 500);
CALL post_code (6017, 'Cordova', 'Philippines', 200);
CALL post_code (2019, 'Rochefort', 'Switzerland', 550);
CALL post_code (4122, 'Akina', 'New Zealand', 250);


-- fetch
SELECT region, convert_to_peso(ticket_price) FROM post_code;
SELECT * FROM post_code
SELECT * FROM audit_log

