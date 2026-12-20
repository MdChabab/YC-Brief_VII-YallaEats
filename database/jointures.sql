
-- display dishes with the name and type of cuisine of their restaurant.
SELECT p.plat_id, p.nom AS plate_name, r.nom AS restaurant_name, r.restaurant_id
    FROM plats p
    FULL OUTER JOIN restaurants r
    ON r.restaurant_id = p.restaurant_id;

-- Calculate the average price of dishes per restaurant with its name.
SELECT r.nom, ROUND(AVG(p.prix), 2) AS Average_Price
    FROM plats p
    INNER JOIN restaurants r
    ON r.restaurant_id = p.restaurant_id
    GROUP BY r.restaurant_id;

-- display restaurants without any dishes.
SELECT r.nom AS restaurant_name
    FROM restaurants r
    LEFT JOIN plats p
    ON p.restaurant_id = r.restaurant_id
    WHERE p.restaurant_id IS NULL; 

-- count dishes by type of cuisine
SELECT r.typecuisine AS type_cuisine, COUNT(p.restaurant_id) 
    FROM restaurants r 
    LEFT JOIN plats p 
    ON r.restaurant_id = p.restaurant_id 
    GROUP BY type_cuisine;