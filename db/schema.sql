CREATE DATABASE IF NOT EXISTS inventorydb;
USE inventorydb;

CREATE TABLE IF NOT EXISTS inventory (
  barcode  CHAR(12)     NOT NULL PRIMARY KEY,
  name     VARCHAR(100) NOT NULL,
  quantity INT UNSIGNED NOT NULL DEFAULT 0,
  CONSTRAINT chk_barcode CHECK (barcode REGEXP '^[0-9]{12}$')
);
