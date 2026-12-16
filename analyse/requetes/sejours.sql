-- Exemple à adapter avec votre DIM. Une ligne par séjour de MCO.
-- Les noms après AS doivent rester ceux-ci. Aucun nom, aucune date de naissance.
SELECT
  s.num_sejour        AS id_sejour,
  s.annee_sortie      AS annee,
  s.mois_sortie       AS mois,
  s.duree_nuits       AS duree,
  s.ghm               AS ghm,
  s.ghs               AS ghs,
  s.diag_principal    AS dp,
  s.diag_relie        AS dr,
  s.diags_associes    AS das,          -- tous les codes dans une cellule, séparés par des virgules
  s.mode_sortie       AS mode_sortie,
  s.destination       AS destination
FROM sejours_mco s
WHERE s.annee_sortie = 2025
