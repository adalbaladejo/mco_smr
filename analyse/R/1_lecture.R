# Lecture des séjours.
# Chaque lecteur rend la MÊME table, quelle que soit la source. Le reste de
# l'analyse ne connaît que cette table : pour ajouter une source, il suffit
# d'ajouter une fonction lire_xxx() et une ligne dans lecteurs.

COLONNES <- c("id_sejour", "annee", "mois", "duree", "ghm", "ghs",
              "dp", "dr", "das", "mode_sortie", "destination")

lire_fictif <- function(cfg) donnees_fictives()

lire_csv <- function(cfg) {
  p <- cfg$csv
  if (!file.exists(p$fichier)) stop("Fichier introuvable : ", p$fichier)
  brut <- utils::read.table(p$fichier, sep = p$separateur, header = TRUE, quote = "\"",
                            colClasses = "character", fileEncoding = p$encodage,
                            check.names = FALSE, comment.char = "", na.strings = c("", "NA"))
  cols <- Filter(function(x) !is.null(x) && nzchar(x), p$colonnes)
  absentes <- setdiff(unlist(cols), names(brut))
  if (length(absentes)) stop("Colonnes absentes du fichier : ", paste(absentes, collapse = ", "),
                             ". Corrigez csv/colonnes dans la configuration.")
  stats::setNames(brut[unlist(cols)], names(cols))
}

lire_pmeasyr <- function(cfg) {
  if (!requireNamespace("pmeasyr", quietly = TRUE))
    stop("Installez pmeasyr : remotes::install_github('GuillaumePressiat/pmeasyr')")
  p <- cfg$pmeasyr
  lire_annee <- function(an) {
    rsa <- pmeasyr::irsa(finess = p$finess, annee = an, mois = p$mois, path = p$dossier,
                         lib = FALSE, typi = 2, tolower_names = TRUE, progress = FALSE)$rsa
    data.frame(id_sejour = paste(an, rsa$cle_rsa), annee = rsa$ansor, mois = rsa$moissor,
               duree = rsa$duree, ghm = rsa$ghm, ghs = rsa$noghs, dp = rsa$dp, dr = rsa$dr,
               das = rsa$das, mode_sortie = rsa$schpmsi, destination = rsa$dest)
  }
  do.call(rbind, lapply(p$annees, lire_annee))
}

lire_base <- function(cfg) {
  for (pkg in c("DBI", "odbc")) if (!requireNamespace(pkg, quietly = TRUE))
    stop("Installez le package ", pkg)
  con <- DBI::dbConnect(odbc::odbc(), dsn = cfg$base$dsn)
  on.exit(DBI::dbDisconnect(con))
  DBI::dbGetQuery(con, paste(readLines(cfg$base$requete, encoding = "UTF-8"), collapse = "\n"))
}

lecteurs <- list(fictif = lire_fictif, csv = lire_csv, pmeasyr = lire_pmeasyr, base = lire_base)

lire_config <- function() {
  f <- if (file.exists("config.local.yml")) "config.local.yml" else "config.yml"
  yaml::read_yaml(f)
}

lire_sejours <- function(cfg) {
  lecteur <- lecteurs[[cfg$source]]
  if (is.null(lecteur)) stop("Source inconnue : ", cfg$source,
                             ". Choix : ", paste(names(lecteurs), collapse = ", "))
  normaliser(lecteur(cfg))
}

# Met la table au format commun et écarte ce qui n'est pas analysable.
normaliser <- function(d) {
  d <- as.data.frame(d, stringsAsFactors = FALSE)
  names(d) <- tolower(names(d))
  manque <- setdiff(c("duree", "ghm"), names(d))
  if (length(manque)) stop("Colonne obligatoire absente : ", paste(manque, collapse = ", "))
  for (x in setdiff(COLONNES, names(d))) d[[x]] <- NA
  d <- d[COLONNES]
  texte <- function(x) { x <- trimws(toupper(as.character(x))); x[is.na(x)] <- ""; x }
  entier <- function(x) suppressWarnings(as.integer(as.character(x)))
  for (x in c("ghm", "dp", "dr", "das", "mode_sortie", "destination")) d[[x]] <- texte(d[[x]])
  for (x in c("annee", "mois", "duree", "ghs")) d[[x]] <- entier(d[[x]])
  lus <- nrow(d)
  ok <- !is.na(d$duree) & d$duree >= 1 & nchar(d$ghm) == 6 & substr(d$ghm, 1, 2) != "90"
  d <- d[ok, ]
  # Plusieurs lignes pour un même séjour fausseraient tous les effectifs.
  id <- d$id_sejour
  if (!all(is.na(id)) && anyDuplicated(id[!is.na(id)]))
    stop("Un même id_sejour apparaît plusieurs fois : il faut une ligne par séjour.")
  attr(d, "lus") <- lus
  d
}
