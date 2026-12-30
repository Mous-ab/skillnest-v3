USE skillnest;

-- =========================================================
-- 1) Doublon d'email dans users → ERROR 1062
-- =========================================================
-- INSERT INTO users (name, email, password)
-- VALUES ('Doublon', 'alice@skillnest.test', 'x');

-- =========================================================
-- 2) Supprimer un cours qui a des inscrits → ERROR 1451
-- (RESTRICT sur fk_enrollments_course)
-- =========================================================
-- DELETE FROM courses WHERE id = 1;

-- =========================================================
-- 3) Deux leçons à la même position dans le même cours → ERROR 1062
-- (UNIQUE (course_id, position))
-- =========================================================
-- INSERT INTO lessons (course_id, title, position, duration_minutes)
-- VALUES (1, 'Doublon', 1, 10);

-- =========================================================
-- 4) Position <= 0 → ERROR 3819 (CHECK violé)
-- =========================================================
-- INSERT INTO lessons (course_id, title, position, duration_minutes)
-- VALUES (1, 'Bad', 0, 10);

-- =========================================================
-- 5) Durée <= 0 → ERROR 3819 (CHECK violé)
-- =========================================================
-- INSERT INTO lessons (course_id, title, position, duration_minutes)
-- VALUES (1, 'Bad', 1, 0);

-- =========================================================
-- 6) Progression > 100 → ERROR 3819
-- =========================================================
-- INSERT INTO enrollments (user_id, course_id, progress)
-- VALUES (2, 2, 150);

-- =========================================================
-- 7) S'inscrire deux fois au même cours → ERROR 1062
-- (UNIQUE (user_id, course_id))
-- =========================================================
-- INSERT INTO enrollments (user_id, course_id, progress)
-- VALUES (1, 1, 10);

-- =========================================================
-- 8) Supprimer un apprenant supprime ses inscriptions (CASCADE)
-- =========================================================
-- SELECT COUNT(*) FROM enrollments WHERE user_id = 1;  -- avant : 2
-- DELETE FROM users WHERE id = 1;
-- SELECT COUNT(*) FROM enrollments WHERE user_id = 1;  -- après : 0