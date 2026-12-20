-- ------------------ displaying


-- display plates
SELECT * FROM plats;

-- display nom and  prix of plates
SELECT nom, prix FROM plats;

-- display restaurants and their typecuisine
SELECT nom, typecuisine FROM restaurants;

-- display categories without doubles
SELECT DISTINCT categorie FROM plats;


-- ----------------- Filtering


-- display Desserts
SELECT * FROM plats WHERE categorie = 'Dessert';

-- display plates of restaurant 2
SELECT * FROM plats WHERE restaurant_id = 2;

-- display plates taking more than 45 minutes
SELECT * FROM plats WHERE temps_preparation > '45 minutes'::interval;

-- dislpay plates between 30 et 80 DH
SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

-- search plates containing « poulet » in nom
SELECT * FROM plats WHERE nom ILIKE '%poulet%';

-- display Tajines, Couscous and Pastillas in a query
SELECT * FROM plats WHERE nom ILIKE '%Tajine%' OR nom ILIKE '%Couscous%' OR nom ILIKE '%Pastilla%';

-- display restaurants closed of type healthy
SELECT * FROM restaurants WHERE ouvert = false AND typecuisine = 'healthy';


-- ----------------- Sorting and limiting


-- order plates by most recent
SELECT * FROM plats ORDER BY date_ajout DESC;

-- display the Top 5 most ordered dishes
SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;

-- display the 3 cheapest dishes
SELECT * FROM plats ORDER BY prix LIMIT 3;

-- order by categorie then by nom
SELECT * FROM plats ORDER BY categorie, nom;

-- display latest added dishes
SELECT * FROM plats ORDER BY date_ajout DESC LIMIT 10;


-- ----------------- calculating


-- count the total number of dishes
SELECT COUNT(*) FROM plats;

-- calculate the average price to 2 decimal places.
SELECT ROUND(AVG(prix), 2) FROM plats;

-- display the minimum and maximum price
SELECT MIN(prix), MAX(prix) FROM plats;

-- calculate the total number of orders
SELECT SUM(nombre_commandes) AS total_commandes FROM plats;

-- calculate the total preparation time in hours
SELECT SUM(temps_preparation) AS total_preperation_time FROM plats; -- SUM function aggregates minutes into hours since I defined total_preperation as INTERVAL

-- display restaurants offering at least 5 dishes
SELECT COUNT(*) AS total_plates FROM plats WHERE restaurant_id = 1;


-- ---------------- grouping


-- count plates by category
SELECT categorie, COUNT(*) AS nombre_plats 
    FROM plats 
    GROUP BY categorie 
    ORDER BY nombre_plats DESC;

-- calculate the orders by category from most to least ordered
SELECT categorie, SUM(nombre_commandes) AS total_commandes 
    FROM plats 
    GROUP BY categorie 
    ORDER BY total_commandes DESC;

-- display categories containing at least 3 dishes
SELECT categorie, COUNT(categorie) AS category_count
    FROM plats
    GROUP BY categorie
    HAVING COUNT(categorie) > 2;

-- count the dishes per restaurant
SELECT r.nom, COUNT(p.plat_id) AS nombre_plats 
    FROM restaurants r
    LEFT JOIN plats p 
    ON r.restaurant_id = p.restaurant_id
    GROUP BY r.restaurant_id, r.nom
    ORDER BY nombre_plats DESC;

-- display restaurants offering at least 5 dishes
SELECT r.nom, COUNT(p.plat_id) AS nombre_plats 
    FROM restaurants r
    LEFT JOIN plats p 
    ON r.restaurant_id = p.restaurant_id
    GROUP BY r.restaurant_id, r.nom
    HAVING COUNT(p.plat_id) >= 5
    ORDER BY nombre_plats DESC;