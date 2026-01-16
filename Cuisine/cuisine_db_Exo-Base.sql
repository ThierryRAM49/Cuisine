/* Exercice 1 – Afficher toutes les catégories
Objectif : Lire toutes les lignes dʼune table simple.
Énoncé :
Affichez tous les enregistrements de la table categories .
  */

SELECT *
FROM categories;

/*  Exercice 2 – Afficher les recettes
Objectif : Lire les données dʼune table avec plusieurs colonnes.
Énoncé :
Affichez les titres et descriptions de toutes les recettes
 */
SELECT titre, description
FROM recettes;

/* Exercice 3 – Afficher les ingrédients
Objectif : Lire toutes les lignes dʼune table simple.
Énoncé :
Affichez tous les ingrédients disponibles.
  */

SELECT *
FROM ingredients;

/*  Exercice 4 – Sélectionner les recettes dʼune
catégorie
Objectif : Filtrer avec WHERE .
Énoncé :
Affichez toutes les recettes qui appartiennent à la catégorie “Entréeˮ.
 */

SELECT*
FROM recettes
WHERE id_categorie = 1;

/*  Exercice 5 – Ajouter une nouvelle recette
Objectif : Insérer des données.
Énoncé :
Ajoutez une nouvelle recette nommée “Soupe de légumesˮ dans la catégorie
“Entréeˮ. La description peut être : “Soupe chaude et saine aux légumes de
saisonˮ. */

INSERT INTO recettes (id_categorie, titre, description)
VALUES (1, 'Soupe de légumes', 'Soupe chaude et saine aux légumes de saison');


/* Exercice 6 – Modifier une recette
Objectif : Mettre à jour une ligne avec UPDATE .
Énoncé :
Modifiez la description de la recette “Pâtes à lʼhuile dʼoliveˮ pour ajouter :
“Recette italienne classiqueˮ.
  */

SELECT *
FROM recettes
WHERE id = 2;

UPDATE recettes
SET description = 'Recette italienne classique'
WHERE id = 2;

/* Exercice 7 – Supprimer une recette
Objectif : Supprimer une ligne avec DELETE .
Énoncé :
Supprimez la recette “Crêpes sucréesˮ de la base de données.
  */
 /* Supprimer les liens dans recette_ingredient: */

DELETE FROM recette_ingredient
WHERE id_recette = 3;


/* ou cibler par nom de recette: 
DELETE ri
FROM recette_ingredient AS ri
JOIN recettes AS r ON r.id = ri.id_recette
WHERE r.nom = 'Crêpes sucrées';
 */
/* puis ensuite supprimer la recette  */

DELETE FROM recettes
WHERE id = 3;

/* ou par nom :

DELETE FROM recettes
WHERE nom = 'Crêpes sucrées';
*/

 /* Si c’était une vraie application:

ALTER TABLE recette_ingredient
DROP FOREIGN KEY recette_ingredient_ibfk_1,
ADD CONSTRAINT recette_ingredient_ibfk_1
  FOREIGN KEY (id_recette) REFERENCES recettes(id)
  ON DELETE CASCADE;
 */

/*  Exercice 8 – Lister les ingrédients dʼune recette
Objectif : Utiliser une jointure simple.
Énoncé :
Affichez la liste des ingrédients utilisés dans la recette “Salade Capreseˮ.
Affichez uniquement les noms des ingrédients.
 */

SELECT i.nom
FROM recette_ingredient AS ri
JOIN ingredients AS i ON i.id = ri.id_ingredient
WHERE ri.id_recette = 1;

/*  Exercice 9 – Lister toutes les recettes avec leur
catégorie
Objectif : Jointure INNER JOIN .
Énoncé :
Affichez toutes les recettes avec le nom de leur catégorie.
Affichez les colonnes : titre (recette) et nom (catégorie).
 */

SELECT r.titre, c.nom
FROM recettes AS r
INNER JOIN categories AS c ON c.id = r.id_categorie;

/* Exercice 10 – Lister toutes les recettes avec leurs
ingrédients
Objectif : Jointures multiples.
Énoncé :
Affichez la liste complète des recettes avec, pour chacune, le nom de tous ses
ingrédients.
Affichez les colonnes : titre (recette), nom (ingrédient).
 */

SELECT r.titre, i.nom
FROM recettes AS r
INNER JOIN recette_ingredient AS ri ON ri.id_recette = r.id
INNER JOIN ingredients AS i ON i.id = ri.id_ingredient;


/* 
Exercice 11 – Rechercher des recettes par ingrédient
Objectif : Filtrer avec jointure.
Énoncé :
Affichez le titre des recettes qui contiennent lʼingrédient “Tomateˮ.
  */

SELECT r.titre
FROM recettes AS r
INNER JOIN recette_ingredient AS ri ON ri.id_recette = r.id
INNER JOIN ingredients AS i ON i.id = ri.id_ingredient
WHERE i.nom = 'Tomate';


/* Exercice 12 – Rechercher les recettes sans un
ingrédient donné
Objectif : Utiliser NOT IN ou LEFT JOIN + WHERE IS NULL .
Énoncé :
Affichez les recettes qui ne contiennent pas lʼingrédient “Sucreˮ.
 */


SELECT r.titre
FROM recettes AS r
LEFT JOIN recette_ingredient AS ri ON ri.id_recette = r.id
LEFT JOIN ingredients AS i ON i.id = ri.id_ingredient
WHERE i.nom IS NULL;

/*  Exercice 13 – Compter le nombre dʼingrédients par
recette
Objectif : Utiliser GROUP BY et COUNT .
Énoncé :
Affichez pour chaque recette le nombre total dʼingrédients utilisés.
Affichez les colonnes : titre (recette) et nombre_ingredients .
 */

SELECT r.titre, COUNT(ri.id_ingredient) AS nombre_ingredients
FROM recettes AS r
LEFT JOIN recette_ingredient AS ri ON ri.id_recette = r.id
GROUP BY r.id;


/*  Exercice 14 – Lister les catégories avec le nombre de
recettes
Objectif : Agrégation et jointure.
Énoncé :
Affichez chaque catégorie avec le nombre de recettes quʼelle contient.
Affichez les colonnes : nom (catégorie) et nombre_recettes .
 */

SELECT c.nom, COUNT(r.id) AS nombre_recettes
FROM categories AS c
LEFT JOIN recettes AS r ON r.id_categorie = c.id
GROUP BY c.id;


/* Exercice 15 – Liste des ingrédients utilisés au moins
une fois
Objectif : Éliminer les ingrédients non utilisés.
Énoncé :
Affichez la liste des ingrédients qui sont utilisés dans au moins une recette.
  */

SELECT DISTINCT i.nom
FROM ingredients AS i
INNER JOIN recette_ingredient AS ri ON ri.id_ingredient = i.id;