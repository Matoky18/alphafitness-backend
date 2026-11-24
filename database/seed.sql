INSERT INTO produit
(id_produit, nom_produit, stock, prix_unitaire, description)
VALUES

-- Musculation
('ha001', 'Haltères', 10, 50, 'Ensemble d''haltères réglables'),
('apmus001', 'Apprareil musculation', 10, 250, 'Appareil complet pour musculation à domicile'),
('ha002', 'Halteres disque', 10, 99, 'Ensemble d''haltères réglables'),
('pubar001', 'Barres de pompes', 10, 30, 'Barres parallèles pour pompes, confortables pour les poignets'),
('apmus002', 'Appareil de musculation mural', 10, 250, 'Station murale pour tractions, dips et abdominaux. Structure métallique robuste, poignées rembourrées pour le confort, permet de travailler le haut du corps efficacement, idéal pour un usage à domicile'),
('susptr001', 'Sangles de suspension', 10, 120, 'Sangles de suspension pour entraînement fonctionnel. Permet de travailler au poids du corps, renforce le gainage et la stabilité, adapté à tous niveaux, compact et facile à installer à domicile'),

-- Cardio
('vel001', 'Vellot Eliptique', 10, 650, 'Appareil cardio complet, fluide, sans impact articulaire'),
('vesp002', 'Vélo Spinning', 10, 250, 'Vélo de spinning pour un entraînement intensif à domicile'),
('cord001', 'Corde à sauter', 10, 15, 'Corde à sauter pour un entraînement cardio efficace et amusant'),
('tapi001', 'Tapis de course', 10, 800, 'Tapis de course pour un entraînement cardio complet à domicile'),
('rame001', 'Rameur', 10, 500, 'Rameur pour un entraînement cardio complet et efficace à domicile'),
('step001', 'Stepper', 10, 300, 'Stepper pour un entraînement cardio efficace et ciblé sur les jambes à domicile'),

-- Vêtement
('vet001', 'Jogging', 10, 10, 'Un jogging confortable et stylé. Pantalon en tissu doux et extensible offrant liberté de mouvement, maintien optimal et évacuation de la transpiration, idéal pour entraînement et usage quotidien'),
('sweat001', 'Ensemble jogging', 10, 75, 'Ensemble jogging respirant confortable pour sport et quotidien. Sweat pantalon extensibles, confortables et respirants, parfaits pour sport et usage quotidien'),
('short001', 'Short', 10, 50, 'Une veste imperméable'),
('debar001', 'Débardeur', 10, 60, 'Un accessoire tendance'),
('debar002', 'Débardeur', 10, 60, 'Un accessoire tendance'),

-- Accessoire
('gant001', 'Gants de musculation', 10, 20, 'Gants pour une meilleure prise en main. Protègent les mains contre les ampoules, améliorent la prise sur la barre et réduisent la douleur pendant l''entraînement'),
('gripo001', 'Gripo', 10, 25, 'Gant de musculation pour améliorer la prise'),
('cqt001', 'Casquette noire', 10, 25, 'Casquette noire sport et lifestyle, pensée pour l''entraînement comme pour le quotidien'),
('sac001', 'Sac de sport', 10, 40, 'Un sac de sport spacieux et pratique pour transporter vos affaires de sport'),
('gourde001', 'Gourde de sport', 10, 15, 'Gourde pratique pour rester hydraté pendant l''entraînement. Facile à transporter, résistante et réutilisable'),
('tapis001', 'Tapis de sport', 10, 40, 'Tapis de sport antidérapant pour vos séances de fitness ou yoga. Surface texturée, confortable, stable et facile à transporter'),

-- Nutrition
('prot001', 'Proteine', 10, 10, 'Proteine pour la récupération musculaire'),
('barprot001', 'Bar Proteine modifié', 10, 10, 'Bar Proteine pour une collation saine'),
('aminoc001', 'Amino Acides', 10, 15, 'Améliorer la performance');


INSERT INTO produit_categorie (id_produit, id_categorie)
SELECT v.id_produit, c.id_categorie
FROM (
    VALUES
    -- Musculation
    ('ha001', 'Musculation'),
    ('apmus001', 'Musculation'),
    ('ha002', 'Musculation'),
    ('pubar001', 'Musculation'),
    ('apmus002', 'Musculation'),
    ('susptr001', 'Musculation'),

    -- Cardio
    ('vel001', 'Cardio'),
    ('vesp002', 'Cardio'),
    ('cord001', 'Cardio'),
    ('tapi001', 'Cardio'),
    ('rame001', 'Cardio'),
    ('step001', 'Cardio'),

    -- Vêtement
    ('vet001', 'Vêtement'),
    ('sweat001', 'Vêtement'),
    ('short001', 'Vêtement'),
    ('debar001', 'Vêtement'),
    ('debar002', 'Vêtement'),

    -- Accessoire
    ('gant001', 'Accessoire'),
    ('gripo001', 'Accessoire'),
    ('cqt001', 'Accessoire'),
    ('sac001', 'Accessoire'),
    ('gourde001', 'Accessoire'),
    ('tapis001', 'Accessoire'),

    -- Nutrition
    ('prot001', 'Nutrition'),
    ('barprot001', 'Nutrition'),
    ('aminoc001', 'Nutrition')
) AS v(id_produit, nom_categorie)

JOIN categorie c
ON c.nom_categorie = v.nom_categorie;