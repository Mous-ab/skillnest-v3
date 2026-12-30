USE skillnest;

-- ============================================================
-- 1) Prémière etape : catalogue avec le nom de la catégorie
-- ============================================================

SELECT c.id, c.titre, c.formateur, c.niveau, cat.nom AS categorie
FROM courses c
INNER JOIN categories cat ON c.categorie_id = cat.id
ORDER BY cat.nom, c.titre;

-- ===========================================================
-- 2) Inner join sur deux tables : leçons d'un cours donné
-- ===========================================================

-- SELECT l.id, l.title, l.position, l.duration_minutes
-- FROM lessons l
-- INNER JOIN courses c ON l.course_id = c.id
-- WHERE c.id = 1
-- ORDER BY l.position;

-- =========================================================
-- 3) INNER JOIN sur 3 tables : inscriptions avec apprenant + cours
-- =========================================================

SELECT e.id, u.name AS apprenant, u.email, c.titre AS cours,
       e.enrolled_at, e.progress
FROM enrollments e
INNER JOIN users u      ON e.user_id   = u.id
INNER JOIN courses c    ON e.course_id = c.id
ORDER BY e.enrolled_at DESC;

-- =========================================================
-- 4) LEFT JOIN : les cours qui n'ont AUCUNE leçon
-- =========================================================

-- SELECT c.id, c.titre
-- FROM courses c
-- LEFT JOIN lessons l ON l.course_id = c.id
-- WHERE l.id IS NULL
-- ORDER BY c.id;

-- =========================================================
-- 5) LEFT JOIN : les apprenants qui n'ont AUCUNE inscription
-- =========================================================

SELECT u.id, u.name, u.email
FROM users u
LEFT JOIN enrollments e ON e.user_id = u.id
WHERE e.id IS NULL
ORDER BY u.id;

-- =========================================================
-- 6) GROUP BY : nombre de cours par catégorie
-- =========================================================

SELECT cat.nom AS categorie, COUNT(c.id) AS nb_cours
FROM categories cat
LEFT JOIN courses c ON c.categorie_id = cat.id
GROUP BY cat.id, cat.nom
ORDER BY nb_cours DESC, cat.nom;

-- =========================================================
-- 7) GROUP BY + HAVING : catégories avec plus de 3 cours
-- =========================================================

SELECT cat.nom AS categorie, COUNT(c.id) AS nb_cours
FROM categories cat
INNER JOIN courses c ON c.categorie_id = cat.id
GROUP BY cat.id, cat.nom
HAVING COUNT(c.id) > 3
ORDER BY nb_cours DESC;

-- =========================================================
-- 8) GROUP BY : nombre de leçons et durée totale par cours
-- =========================================================

-- SELECT c.id, c.titre,
--        COUNT(l.id) AS nb_lecons,
--        COALESCE(SUM(l.duration_minutes), 0) AS duree_totale_min
-- FROM courses c
-- LEFT JOIN lessons l ON l.course_id = c.id
-- GROUP BY c.id, c.titre
-- ORDER BY nb_lecons DESC;

-- =========================================================
-- 9) GROUP BY + HAVING : cours qui ont au moins 2 leçons
-- =========================================================

-- SELECT c.id, c.titre, COUNT(l.id) AS nb_lecons
-- FROM courses c
-- INNER JOIN lessons l ON l.course_id = c.id
-- GROUP BY c.id, c.titre
-- HAVING COUNT(l.id) >= 2
-- ORDER BY nb_lecons DESC;

-- =========================================================
-- 10) GROUP BY : nombre d'inscrits et progression moyenne par cours
-- =========================================================

SELECT c.id, c.titre,
       COUNT(e.id) AS nb_inscrits,
       ROUND(AVG(e.progress), 1) AS progression_moyenne
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.titre
ORDER BY nb_inscrits DESC, progression_moyenne DESC;

-- =========================================================
-- Etape 10 de students count
-- =========================================================
-- Étape 10 : comparer la colonne stockée c.inscrits avec le vrai nombre d'inscriptions
SELECT c.id,
       c.titre,
       c.inscrits AS stocke,
       COUNT(e.id) AS reel,
       (c.inscrits - COUNT(e.id)) AS ecart
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.titre, c.inscrits
ORDER BY ecart DESC;
