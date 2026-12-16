# Recettes de MCO aux tarifs publics 2026, et effet d'un lit libéré plus tôt.

lire_tarifs <- function(fichier) {
  t <- utils::read.csv2(fichier, dec = ".", fileEncoding = "UTF-8", stringsAsFactors = FALSE)
  t[order(t$ghm, t$borne_haute == 0, t$ghs), ]
}

# On cherche d'abord le couple GHM + GHS, puis le GHM seul.
joindre_tarifs <- function(d, tarifs) {
  i <- match(paste(d$ghm, d$ghs), paste(tarifs$ghm, tarifs$ghs))
  j <- match(d$ghm, tarifs$ghm)
  i[is.na(i)] <- j[is.na(i)]
  cbind(d, tarifs[i, c("libelle", "borne_basse", "borne_haute", "forfait",
                       "reduction_forfait", "reduction_jour", "supplement_jour")],
        severite = ifelse(grepl("[1-4]$", d$ghm), substr(d$ghm, 6, 6), "autre"),
        racine = substr(d$ghm, 1, 5), row.names = NULL)
}

recette_mco <- function(d, duree = d$duree) {
  court <- pmax(0, d$borne_basse - duree)
  long <- ifelse(d$borne_haute > 0, pmax(0, duree - d$borne_haute), 0)
  reduction <- ifelse(court == 0, 0, ifelse(d$reduction_jour > 0, court * d$reduction_jour, d$reduction_forfait))
  pmax(0, d$forfait - reduction + long * d$supplement_jour)
}

# Les séjours qui auraient pu prendre le lit : séjours de médecine non bloqués.
sejours_suivants <- function(d) d[!d$bloque & substr(d$ghm, 3, 3) %in% c("M", "Z") & !is.na(d$recette), ]

# Pour chaque séjour : ce que le lit aurait rapporté avec un départ à J14,
# moins ce qu'il a rapporté. On ne compte que des séjours suivants entiers.
ajouter_gain <- function(d, calcul) {
  s <- sejours_suivants(d)
  if (!nrow(s)) stop("Aucun séjour de médecine non bloqué : impossible d'estimer le lit libéré.")
  jours <- pmax(0, d$duree - calcul$jour_transfert)
  d$jours_attente <- jours
  d$sejours_possibles <- floor(jours / (mean(s$duree) + calcul$jours_vides)) * calcul$remplissage
  d$gain <- ifelse(jours == 0, 0,
                   recette_mco(d, calcul$jour_transfert) + d$sejours_possibles * mean(s$recette) - d$recette)
  d
}
