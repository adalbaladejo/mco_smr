# Séjours inventés, pour essayer l'analyse sans aucune donnée réelle.

donnees_fictives <- function(graine = 2025) {
  set.seed(graine)
  groupe <- function(n, racine, niveaux, proba, moyenne, dp, das = "", dest = "", p_dest = 0) {
    niv <- sample(niveaux, n, TRUE, proba)
    duree <- pmax(1, round(stats::rlnorm(n, log(moyenne) - .18 + .35 * (as.integer(niv) - 2), .6)))
    vers <- stats::runif(n) < p_dest
    data.frame(duree, ghm = paste0(racine, niv), dp, das = ifelse(stats::runif(n) < .5, das, ""),
               mode_sortie = ifelse(vers, sample(c("6", "7"), n, TRUE), "8"), destination = ifelse(vers, dest, ""))
  }
  long <- function(n, racine, proba, mediane, dp, das, dest) {
    x <- groupe(n, racine, 1:4, proba, 10, dp, das, dest, .6)
    x$duree <- pmax(10, round(stats::rlnorm(n, log(mediane), .65)))
    x$mode_sortie[x$destination == "7"] <- "8"
    x
  }
  p <- c(.25, .4, .28, .07)
  d <- rbind(
    groupe(700, "04M05", 1:4, p, 7, "J189", "I10"), groupe(650, "05M09", 1:4, p, 8, "I500", "N183", "2", .12),
    groupe(520, "11M04", 1:4, p, 5, "N10", "R33"), groupe(430, "04M20", 1:4, p, 7, "J440", "I10"),
    groupe(360, "10M02", 1:4, p, 6, "E1190", "I10"), groupe(330, "09M05", 1:4, p, 6, "L031", "E119"),
    groupe(260, "18M07", 1:4, p, 8, "A419", "N179", "2", .15), groupe(300, "10M16", 1:4, p, 5, "E876", "I10"),
    groupe(240, "01M30", 1:4, p, 9, "I639", "G819", "2", .35),
    long(62, "01M07", c(.15, .4, .3, .15), 55, "G309", "Z751, F0510", "7"),
    long(34, "20Z06", c(.2, .4, .3, .1), 60, "F106", "Z602, E519", "2"),
    long(21, "23M06", c(.5, .3, .15, .05), 35, "Z590", "Z598", "7"),
    long(45, "05M09", c(.1, .3, .4, .2), 38, "I500", "Z742, N183", "2"),
    long(30, "01M30", c(.05, .25, .4, .3), 45, "I639", "G819, Z740", "2"))
  n <- nrow(d)
  data.frame(id_sejour = seq_len(n), annee = 2025, mois = sample(12, n, TRUE), d, ghs = NA, dr = "")
}
