/*  Exercices bonus SQL — base
cuisine_db */

/* Bonus 1 – Afficher les recettes sans ingrédients
Objectif : Trouver les recettes qui nʼont aucun ingrédient associé.
Énoncé :
Affichez le titre des recettes qui nʼont aucun ingrédient dans la table pivot.   */

SELECT r.titre
FROM recettes AS r
LEFT JOIN recette_ingredient AS ri ON ri.id_recette = r.id
WHERE ri.id_ingredient IS NULL;

/* Bonus 2 – Afficher les catégories sans recettes
Objectif : Identifier les catégories sans aucune recette.
Énoncé :
Affichez le nom des catégories qui ne contiennent aucune recette.*/

SELECT c.nom
FROM categories c
LEFT JOIN recettes r ON r.id_categorie = c.id
WHERE r.id IS NULL;


/*
Bonus 3 – Trouver les ingrédients les plus utilisés
Objectif : Trouver les ingrédients utilisés dans le plus grand nombre de
recettes.
Énoncé :
Affichez les 3 ingrédients les plus utilisés, avec le nombre de recettes dans
lesquelles ils apparaissent.
*/


SELECT i.nom, COUNT(DISTINCT ri.id_recette) AS nb_recettes
FROM ingredients i
JOIN recette_ingredients ri ON ri.id_ingredient = i.id
GROUP BY i.id, i.nom
ORDER BY nb_recettes DESC
LIMIT 3;


  /*

Bonus 4 – Recettes contenant tous les ingrédients d’une liste
Objectif : Requête avancée avec sous-requêtes et regroupement.
Énoncé :
Affichez les titres des recettes qui contiennent tous les ingrédients suivants :
“Tomate”, “Mozzarella” et “Basilic”.*/ 

SELECT r.titre
FROM recettes r
JOIN recette_ingredients ri ON ri.id_recette = r.id
JOIN ingredients i ON i.id = ri.id_ingredient
WHERE i.nom IN ('Tomate', 'Mozzarella', 'Basilic')
GROUP BY r.id, r.titre
HAVING COUNT(DISTINCT i.nom) = 3;





 /*
Bonus 5 – Ingrédients partagés entre deux recettes
Objectif : Trouver les ingrédients communs.
Énoncé :
Exercices bonus SQL — base cuisine_db
1Affichez la liste des ingrédients qui sont utilisés à la fois dans la recette “Salade
Caprese” et dans la recette “Pâtes à l’huile d’olive”.*/ 


SELECT i.nom
FROM ingredients i
JOIN recette_ingredients ri1 ON ri1.id_ingredient = i.id
JOIN recette_ingredients ri2 ON ri2.id_ingredient = i.id
JOIN recettes r1 ON r1.id = ri1.id_recette
JOIN recettes r2 ON r2.id = ri2.id_recette
WHERE r1.titre = 'Salade Caprese'
  AND r2.titre = 'Pâtes à l’huile d’olive';


 /*
Bonus 6 – Nombre moyen d’ingrédients par recette dans
chaque catégorie
Objectif : Calcul d’agrégats groupés.
Énoncé :
Affichez chaque catégorie avec la moyenne du nombre d’ingrédients utilisés
par recette.*/ 


SELECT c.nom AS categorie,
       AVG(nb_ing) AS moyenne_ingredients
FROM (
    SELECT r.id_categorie, COUNT(ri.id_ingredient) AS nb_ing
    FROM recettes r
    JOIN recette_ingredients ri ON ri.id_recette = r.id
    GROUP BY r.id
) t
JOIN categories c ON c.id = t.id_categorie
GROUP BY c.id, c.nom;



  /*
Bonus 7 – Trouver les recettes partageant exactement les
mêmes ingrédients
Objectif : Comparaison complexe avec regroupements.
Énoncé :
Affichez les paires de recettes (titres) qui ont exactement la même liste
d’ingrédients (mêmes ingrédients, mêmes quantités non prises en compte).
*/

SELECT r1.titre AS recette1, r2.titre AS recette2
FROM recettes r1
JOIN recettes r2 ON r1.id < r2.id
WHERE (
    SELECT GROUP_CONCAT(DISTINCT ri1.id_ingredient ORDER BY ri1.id_ingredient)
    FROM recette_ingredients ri1
    WHERE ri1.id_recette = r1.id
) = (
    SELECT GROUP_CONCAT(DISTINCT ri2.id_ingredient ORDER BY ri2.id_ingredient)
    FROM recette_ingredients ri2
    WHERE ri2.id_recette = r2.id
);



/*
Bonus 8 – Recettes avec au moins un ingrédient unique
Objectif : Requête avancée avec exclusion.
Énoncé :
Affichez les titres des recettes qui possèdent au moins un ingrédient qui n’est
utilisé dans aucune autre recette.*/


SELECT DISTINCT r.titre
FROM recettes r
JOIN recette_ingredients ri ON ri.id_recette = r.id
WHERE EXISTS (
    SELECT 1
    FROM recette_ingredients ri2
    WHERE ri2.id_ingredient = ri.id_ingredient
    GROUP BY ri2.id_ingredient
    HAVING COUNT(DISTINCT ri2.id_recette) = 1
);
