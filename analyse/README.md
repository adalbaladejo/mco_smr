# Analyse des séjours PMSI

Repère les patients bloqués dans les séjours de MCO, produit un rapport, et enregistre des totaux que le dashboard peut charger.

> **Aucune donnée de patient ne doit quitter l'hôpital.** L'analyse tourne sur votre poste. Les dossiers `donnees/` et `resultats/` sont ignorés par Git. N'envoyez jamais ces données à une IA ni sur GitHub. Voyez avec le DIM et le délégué à la protection des données avant de commencer.

## Essayer tout de suite, sans données

1. Installez [R](https://cran.r-project.org) et [Quarto](https://quarto.org/docs/get-started/).
2. Dans R : `install.packages(c("ggplot2", "jsonlite", "knitr", "rmarkdown", "yaml"))`
3. Dans un terminal ouvert dans ce dossier : `quarto render`

Le rapport est dans `resultats/patients_bloques.html`. Il utilise des séjours inventés.

## Passer à vos données

Copiez `config.yml` sous le nom `config.local.yml`, puis choisissez la source :

| Ce que le DIM vous donne | `source` | À remplir |
|---|---|---|
| Un fichier CSV, une ligne par séjour | `csv` | Le chemin et le nom de vos colonnes |
| Les fichiers RSA | `pmeasyr` | Finess, années, mois, dossier |
| Un accès à une base | `base` | Le nom de la connexion ODBC et `requetes/sejours.sql` |

Relancez `quarto render`, puis chargez `resultats/resultats.json` dans le dashboard.

**Si le DIM ne peut faire qu'un export**, demandez-lui ces colonnes : durée en nuits, GHM, GHS, diagnostic principal, diagnostic relié, diagnostics associés, mode de sortie, destination, mois et année de sortie. Ni nom, ni date de naissance, ni numéro de dossier.

## Les quatre motifs de repérage

| Onglet | Règle de départ |
|---|---|
| Durée longue | Plus de 30 nuits |
| Au-delà du forfait | Plus long que la borne haute du GHM, et au moins 14 nuits |
| Codes sociaux ou d'attente | Z75.1, Z59, Z74 ou Z60, et au moins 14 nuits |
| Sortie vers l'aval | Sortie vers SMR, longue durée ou hébergement médico-social, et au moins 14 nuits |

Les seuils, les codes et les destinations se changent dans la configuration.

## Modifier l'analyse

| Fichier | Rôle | Pour ajouter |
|---|---|---|
| `R/1_lecture.R` | Met toute source au même format | Une source : une fonction, plus une ligne dans `lecteurs` |
| `R/2_reperage.R` | Définit les motifs | Un onglet : un élément dans `motifs` |
| `R/3_valorisation.R` | Calcule les recettes et le gain | |
| `R/4_resultats.R` | Fait les totaux et masque les petits effectifs | |

Un motif ajouté apparaît tout seul dans le rapport et dans le dashboard.

## Limites

- Seul le MCO est analysé. Les séjours de SMR (RHA) ne sont pas encore lus.
- Les recettes sont calculées aux tarifs publics 2026, quelle que soit l'année des séjours, hors coefficients et suppléments. Ce ne sont pas vos recettes facturées.
- Un séjour repéré n'est pas forcément un patient bloqué : relisez un échantillon de dossiers.
- Les effectifs de moins de 11 sont masqués. Faites quand même valider `resultats.json` par le DIM avant de le sortir de l'hôpital.
