# Simulateur MCO vers SMR

> **Version d'essai, non validée.** Outil personnel, non officiel, qui n'engage aucun établissement. À n'utiliser ni pour décider, ni pour coder, ni pour facturer.

Une page HTML/JS autonome qui montre ce que change, en recettes, le transfert en SMR d'un patient qui bloque un lit de MCO : [Dashboard en ligne](https://adalbaladejo.github.io/mco_smr/).

## Utilisation

Ouvrir `index.html` dans un navigateur. Rien à installer, aucune connexion nécessaire.

Les réglages restent dans le navigateur. Ne saisir aucune donnée de patient.

## Documents

- [JUSTIFICATIF.md](JUSTIFICATIF.md) : raisonnement, formules, exemple détaillé, résultats et limites.
- [analyse/](analyse/README.md) : analyse Quarto à lancer sur un poste de l'hôpital, pour charger de vrais totaux PMSI dans le dashboard.
- [SOURCES.md](SOURCES.md) : sources, et ce qui a été réellement lu.

## Limites

- Coefficients, forfait journalier, médicaments en sus, transport et dotations non comptés.
- Durées, motifs des séjours et taux de remplissage : hypothèses modifiables.
