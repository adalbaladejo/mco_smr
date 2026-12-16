# Repérage des patients bloqués.
# Un motif = un onglet dans le rapport et dans le dashboard. Pour en ajouter un,
# ajoutez un élément à cette liste. test() reçoit les séjours et les règles,
# et rend TRUE pour les séjours repérés.

codes_du_sejour <- function(d) gsub(".", "", paste(d$dp, d$dr, d$das), fixed = TRUE)

motifs <- list(
  duree = list(
    titre = "Durée longue",
    definition = function(r) sprintf("Séjour de plus de %d nuits.", r$duree_longue),
    test = function(d, r) d$duree > r$duree_longue),
  forfait = list(
    titre = "Au-delà du forfait",
    definition = function(r) sprintf("Séjour plus long que la borne haute de son GHM, et au moins %d nuits.",
                                     r$duree_min_forfait),
    test = function(d, r) !is.na(d$borne_haute) & d$borne_haute > 0 & d$duree > d$borne_haute &
      d$duree >= r$duree_min_forfait),
  codes = list(
    titre = "Codes sociaux ou d'attente",
    definition = function(r) sprintf("Un code %s dans le séjour, et au moins %d nuits.",
                                     paste(r$codes, collapse = ", "), r$duree_min_codes),
    test = function(d, r) grepl(paste0("(^|[^A-Z0-9])(", paste(r$codes, collapse = "|"), ")"),
                                codes_du_sejour(d)) & d$duree >= r$duree_min_codes),
  sortie = list(
    titre = "Sortie vers l'aval",
    definition = function(r) sprintf("Sortie vers le SMR, la longue durée ou un hébergement médico-social, et au moins %d nuits.",
                                     r$duree_min_sortie),
    test = function(d, r) d$destination %in% r$destinations & d$mode_sortie != "9" &
      d$duree >= r$duree_min_sortie)
)

reperer <- function(d, regles) {
  for (m in names(motifs)) d[[paste0("motif_", m)]] <- motifs[[m]]$test(d, regles)
  d$bloque <- rowSums(d[paste0("motif_", names(motifs))]) > 0
  d
}
