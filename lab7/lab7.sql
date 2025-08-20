
select * from LAB4_sourcedata

select * from BranchDistribution

select * from province

ALTER TABLE province
ADD Latitude  DECIMAL(9,6),
    Longitude DECIMAL(9,6);
/*INSERT INTO province (Latitude, Longitude) VALUES
(26.483700, 87.283000), -- Province 1 (Koshi)
(26.728800, 85.925000), -- Province 2 (Madhesh)
(27.416000, 85.033000), -- Bagmati
(28.209600, 83.985600), -- Gandaki
(27.700000, 83.450000), -- Lumbini
(28.600000, 81.633300), -- Karnali
(28.700000, 80.600000); -- Sudurpashchim
*/
UPDATE province SET Latitude = 26.483700, Longitude = 87.283000 WHERE province = 'Koshi';
UPDATE province SET Latitude = 26.728800, Longitude = 85.925000 WHERE province = 'Madhesh';
UPDATE province SET Latitude = 27.416000, Longitude = 85.033000 WHERE province = 'Bagmati';
UPDATE province SET Latitude = 28.209600, Longitude = 83.985600 WHERE province = 'Gandaki';
UPDATE province SET Latitude = 27.700000, Longitude = 83.450000 WHERE province = 'Lumbini';
UPDATE province SET Latitude = 28.600000, Longitude = 81.633300 WHERE province = 'Karnali';
UPDATE province SET Latitude = 28.700000, Longitude = 80.600000 WHERE province = 'Sudur Paschim';


SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE, CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'province';

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'province';

CREATE TABLE ProvinceCoordinates (
    ProvinceName VARCHAR(50) PRIMARY KEY,
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6)
);

INSERT INTO ProvinceCoordinates (ProvinceName, Latitude, Longitude) VALUES
('Koshi',         26.483700, 87.283000),
('Madhesh',       26.728800, 85.925000),
('Bagmati',       27.416000, 85.033000),
('Gandaki',       28.209600, 83.985600),
('Lumbini',       27.700000, 83.450000),
('Karnali',       28.600000, 81.633300),
('Sudur Paschim', 28.700000, 80.600000);

select * from ProvinceCoordinates;
