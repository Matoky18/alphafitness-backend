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


-- Catégories (id_categorie généré automatiquement par PostgreSQL)
INSERT INTO categorie (nom_categorie)
VALUES
('Musculation'),
('Cardio'),
('Vêtement'),
('Accessoire'),
('Nutrition');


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


-- Photos (fichiers dans public/images, servis sous /images)
-- Pour chaque produit : photo principale d'abord, puis photos secondaires
INSERT INTO photo (url)
VALUES
-- Musculation
('/images/AltereReglable.png'),
('/images/new2.png'),
('/images/haltfondblanc.png'), ('/images/halt3.png'), ('/images/halt2.png'),
('/images/barrePompe.png'), ('/images/barrePompe2.png'),
('/images/appareilmusculationphoto1.png'),
('/images/susptrphoto0.png'),

-- Cardio
('/images/velotelliptique.png'),
('/images/velospinning.png'),
('/images/cordeasauter.png'),
('/images/tapisdecourse.png'),
('/images/rameur.png'),
('/images/stepper.png'),

-- Vêtement
('/images/joggingsolofb.png'), ('/images/jogging01.png'), ('/images/jogging03.png'),
('/images/ensemblejoggingfb.png'), ('/images/sweetfb.png'), ('/images/joggingfb.png'),
('/images/produit5.png'), ('/images/dosproduit5.png'),
('/images/produit6.png'),
('/images/debbleu2.png'),

-- Accessoire
('/images/gantphoto2.png'), ('/images/gantphoto3.png'), ('/images/gantphoto1.png'), ('/images/gantphoto4.png'),
('/images/gripofondblanc.png'),
('/images/csqnoireprof1.png'), ('/images/csqnoire1.png'), ('/images/csqnoiredos.png'),
('/images/casquettenoirehomme.png'), ('/images/csqnoireprof2.png'),
('/images/sac1.png'), ('/images/sac0.png'), ('/images/sac2.png'),
('/images/gourdephoto1.png'),
('/images/tapisphoto01.png'),

-- Nutrition
('/images/proteine1.png'),
('/images/proteine2.png'),
('/images/proteine3.png'), ('/images/proteine3dos.png');


INSERT INTO produit_photo (id_produit, id_photo)
SELECT v.id_produit, p.id_photo
FROM (
    VALUES
    -- Musculation
    ('ha001', '/images/AltereReglable.png'),
    ('apmus001', '/images/new2.png'),
    ('ha002', '/images/haltfondblanc.png'),
    ('ha002', '/images/halt3.png'),
    ('ha002', '/images/halt2.png'),
    ('pubar001', '/images/barrePompe.png'),
    ('pubar001', '/images/barrePompe2.png'),
    ('apmus002', '/images/appareilmusculationphoto1.png'),
    ('susptr001', '/images/susptrphoto0.png'),

    -- Cardio
    ('vel001', '/images/velotelliptique.png'),
    ('vesp002', '/images/velospinning.png'),
    ('cord001', '/images/cordeasauter.png'),
    ('tapi001', '/images/tapisdecourse.png'),
    ('rame001', '/images/rameur.png'),
    ('step001', '/images/stepper.png'),

    -- Vêtement
    ('vet001', '/images/joggingsolofb.png'),
    ('vet001', '/images/jogging01.png'),
    ('vet001', '/images/jogging03.png'),
    ('sweat001', '/images/ensemblejoggingfb.png'),
    ('sweat001', '/images/sweetfb.png'),
    ('sweat001', '/images/joggingfb.png'),
    ('short001', '/images/produit5.png'),
    ('short001', '/images/dosproduit5.png'),
    ('debar001', '/images/produit6.png'),
    ('debar002', '/images/debbleu2.png'),

    -- Accessoire
    ('gant001', '/images/gantphoto2.png'),
    ('gant001', '/images/gantphoto3.png'),
    ('gant001', '/images/gantphoto1.png'),
    ('gant001', '/images/gantphoto4.png'),
    ('gripo001', '/images/gripofondblanc.png'),
    ('cqt001', '/images/csqnoireprof1.png'),
    ('cqt001', '/images/csqnoire1.png'),
    ('cqt001', '/images/csqnoiredos.png'),
    ('cqt001', '/images/casquettenoirehomme.png'),
    ('cqt001', '/images/csqnoireprof2.png'),
    ('sac001', '/images/sac1.png'),
    ('sac001', '/images/sac0.png'),
    ('sac001', '/images/sac2.png'),
    ('gourde001', '/images/gourdephoto1.png'),
    ('tapis001', '/images/tapisphoto01.png'),

    -- Nutrition
    ('prot001', '/images/proteine1.png'),
    ('barprot001', '/images/proteine2.png'),
    ('aminoc001', '/images/proteine3.png'),
    ('aminoc001', '/images/proteine3dos.png')
    
) AS v(id_produit, url)

JOIN photo p
ON p.url = v.url;