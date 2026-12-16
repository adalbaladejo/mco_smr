# Passage aux totaux. Rien de ce qui sort d'ici ne décrit un patient seul.

# Masque les petits effectifs. S'il n'y en a qu'un, on masque aussi le suivant :
# sinon une simple soustraction au total le révélerait.
masquer <- function(n, seuil) {
  petit <- n > 0 & n < seuil
  if (sum(petit) == 1 && sum(n > 0) > 1) {
    reste <- which(n > 0 & !petit)
    petit[reste[which.min(n[reste])]] <- TRUE
  }
  ifelse(petit, NA, n)
}

compter <- function(x, niveaux, seuil) {
  n <- masquer(as.integer(table(factor(x, levels = niveaux))), seuil)
  data.frame(nom = niveaux, n = n)
}

TRANCHES <- c(0, 7, 14, 30, 60, 90, 180, Inf)
NOMS_TRANCHES <- c("7 nuits ou moins", "8 à 14", "15 à 30", "31 à 60", "61 à 90", "91 à 180", "plus de 180")

resumer_motif <- function(d, id, cfg) {
  seuil <- cfg$seuil_petits_effectifs
  m <- motifs[[id]]
  x <- d[d[[paste0("motif_", id)]], ]
  base <- list(id = id, titre = m$titre, definition = m$definition(cfg$regles))
  if (nrow(x) < seuil) return(c(base, list(n = if (nrow(x) == 0) 0L else NA, detail = FALSE)))
  v <- x[!is.na(x$recette), ]
  racines <- sort(table(x$racine), decreasing = TRUE)
  racines <- racines[racines >= seuil]
  racines <- racines[seq_len(min(5, length(racines)))]
  nom <- function(r) sub(", (niveau [1-4]|très courte durée).*$", "", x$libelle[match(r, x$racine)])
  c(base, list(
    n = nrow(x), detail = TRUE,
    duree_mediane = stats::median(x$duree), duree_moyenne = round(mean(x$duree), 1),
    q1 = unname(stats::quantile(x$duree, .25)), q3 = unname(stats::quantile(x$duree, .75)),
    jours = sum(x$duree), jours_attente = sum(x$jours_attente),
    n_valorises = if (nrow(v) >= seuil && nrow(x) - nrow(v) >= seuil || nrow(v) == nrow(x)) nrow(v) else NA,
    recette_par_jour = if (nrow(v) >= seuil) round(sum(v$recette) / sum(v$duree)) else NA,
    sejours_possibles = if (nrow(v) >= seuil) round(sum(v$sejours_possibles)) else NA,
    gain = if (nrow(v) >= seuil) round(sum(v$gain)) else NA,
    severite = compter(x$severite, c("1", "2", "3", "4", "autre"), seuil),
    durees = compter(cut(x$duree, TRANCHES, NOMS_TRANCHES), NOMS_TRANCHES, seuil),
    ghm = data.frame(racine = names(racines), libelle = nom(names(racines)), n = as.integer(racines))))
}

# Les séjours suivants en dix groupes de même taille, du plus court au plus long :
# cela garde la vraie variété des durées sans montrer aucun séjour.
resumer_suivants <- function(d, seuil) {
  s <- sejours_suivants(d)
  if (nrow(s) < 10 * seuil) return(NULL)
  s <- s[order(s$duree, s$recette), ]
  g <- ceiling(seq_len(nrow(s)) / nrow(s) * 10)
  melange <- c(6, 2, 9, 4, 7, 1, 10, 3, 8, 5)
  list(n = nrow(s), duree_moyenne = round(mean(s$duree), 1), recette_moyenne = round(mean(s$recette)),
       groupes = data.frame(duree = pmax(1, round(tapply(s$duree, g, mean)))[melange],
                            recette = round(tapply(s$recette, g, mean))[melange]))
}

resultats <- function(d, cfg) {
  seuil <- cfg$seuil_petits_effectifs
  mois <- nrow(unique(d[!is.na(d$annee) & !is.na(d$mois), c("annee", "mois")]))
  n <- sum(d$bloque)
  list(version = 1, fictif = identical(cfg$source, "fictif"),
       periode = if (all(is.na(d$annee))) NA else paste(unique(range(d$annee, na.rm = TRUE)), collapse = " à "),
       nb_mois = if (mois == 0) 12 else mois,
       jour_transfert = cfg$calcul$jour_transfert, remplissage = cfg$calcul$remplissage, seuil = seuil,
       sejours = nrow(d), bloques = if (n > 0 && n < seuil) NA else n,
       suivants = resumer_suivants(d, seuil),
       motifs = unname(lapply(names(motifs), function(id) resumer_motif(d, id, cfg))))
}

ecrire_json <- function(r, fichier) {
  dir.create(dirname(fichier), showWarnings = FALSE, recursive = TRUE)
  jsonlite::write_json(r, fichier, auto_unbox = TRUE, na = "null", null = "null", digits = 4, pretty = TRUE)
}
