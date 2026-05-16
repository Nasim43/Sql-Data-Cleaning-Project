select * from housing_data hd ;

-- question 1: standardize sales data


ALTER TABLE housing_data 
ADD COLUMN SaleDateConverted DATE;

UPDATE housing_data 
SET SaleDateConverted = "SaleDate"::date;



SELECT "SaleDate", SaleDateConverted 
FROM housing_data;


--- question 2 : populate property address date


SELECT a."ParcelID", a."PropertyAddress", b."ParcelID", b."PropertyAddress", 
       COALESCE(a."PropertyAddress", b."PropertyAddress")
FROM housing_data a
JOIN housing_data b
	ON a."ParcelID" = b."ParcelID"
	AND a."UniqueID " <> b."UniqueID "
WHERE a."PropertyAddress" IS NULL;


UPDATE housing_data
SET "PropertyAddress" = b."PropertyAddress"
FROM housing_data b
WHERE housing_data."ParcelID" = b."ParcelID"
  AND housing_data."UniqueID " <> b."UniqueID "
  AND housing_data."PropertyAddress" IS NULL;

-----question no. 3 breaking out address into individual Columns (Address , city , state)

ALTER TABLE housing_data 
ADD COLUMN PropertySplitAddress VARCHAR(255),
ADD COLUMN PropertySplitCity VARCHAR(255);

UPDATE housing_data
SET PropertySplitAddress = SPLIT_PART("PropertyAddress", ',', 1),
    PropertySplitCity = TRIM(SPLIT_PART("PropertyAddress", ',', 2));


SELECT "PropertyAddress", PropertySplitAddress, PropertySplitCity 
FROM housing_data;



--delect unused colums

ALTER TABLE housing_data 
DROP COLUMN "PropertyAddress", 
DROP COLUMN "SaleDate", 
DROP COLUMN "OwnerAddress", 
DROP COLUMN "TaxDistrict";


SELECT * 
FROM housing_data 
LIMIT 5;

---change Y and N to Yes and No in 'sold as vacant' field 

SELECT DISTINCT("SoldAsVacant"), COUNT("SoldAsVacant")
FROM housing_data
GROUP BY "SoldAsVacant"
ORDER BY 2;


UPDATE housing_data
SET "SoldAsVacant" = CASE 
	WHEN "SoldAsVacant" = 'Y' THEN 'Yes'
	WHEN "SoldAsVacant" = 'N' THEN 'No'
	ELSE "SoldAsVacant"
END;



----remove duplicate ----

WITH row_num_cte AS (
    SELECT "UniqueID ",
           ROW_NUMBER() OVER (
               PARTITION BY "ParcelID",
                            PropertySplitAddress,
                            "SalePrice",
                            SaleDateConverted,
                            "LegalReference"
               ORDER BY "UniqueID "
           ) AS row_num
    FROM housing_data
)
SELECT * 
FROM row_num_cte 
WHERE row_num > 1;



DELETE FROM housing_data
WHERE "UniqueID " IN (
    SELECT "UniqueID "
    FROM (
        SELECT "UniqueID ",
               ROW_NUMBER() OVER (
                   PARTITION BY "ParcelID",
                                PropertySplitAddress,
                                "SalePrice",
                                SaleDateConverted,
                                "LegalReference"
                   ORDER BY "UniqueID "
               ) AS row_num
        FROM housing_data
    ) t
    WHERE t.row_num > 1
);














