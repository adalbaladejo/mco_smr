# Sources du simulateur MCO vers SMR

Consultées le 15 décembre 2026. 

## Données de tarifs

| Source | Utilisée pour | 
|---|---|
| [refpmsi](https://github.com/denisGustin/refpmsi), Denis Gustin, version `6318efc` du 5 novembre 2026, licence GPL-3 | Tarifs publics 2026 des GHS et des GMT, bornes, durées moyennes par GHM | 
| [nomensland](https://github.com/GuillaumePressiat/nomensland), Guillaume Pressiat, version `2d00fc0` du 12 avril 2026 | Contrôle croisé des GHS des six patients bloqués | 

## Textes et documents officiels

| Source | Utilisée pour | 
|---|---|
| ATIH, [campagne MCO et HAD 2026](https://www.atih.sante.fr/campagnes-de-financement/campagne-de-financement-des-etablissements-mco-et-had-2026) | Retrouver les annexes tarifaires officielles | 
| ATIH, [campagne SMR 2026](https://www.atih.sante.fr/campagnes-de-financement/campagne-de-financement-des-etablissements-smr-2026) | Tarifs SMR inchangés en 2026 ; annexes tarifaires officielles |
| [Arrêté du 4 décembre 2023](https://www.fhf.fr/sites/default/files/2023-12/Arr%C3%AAt%C3%A9%20041223%20relatif%20%C3%A0%20la%20classification%20%20et%20prestations%20hospitalisation%20SMR.pdf) | Paiement du SMR et forfait hebdomadaire après 90 jours | 
| ATIH, [guide méthodologique SMR 2024](https://atih.sante.fr/sites/default/files/public/content/4665/guide_methodologique_smr_2024.15.sante_.pdf) | Emploi des codes Z59 et Z75.1 | 
| ATIH, [manuel des GME 2024, volume 2](https://atih.sante.fr/sites/default/files/public/content/4666/mg_gme_2024.18.sante_.vol2_.pdf) | Groupes SMR : démence (0127), Korsakoff (1909), logement (2309) | 
| ATIH, [manuel des GHM 2024, CMD 23](https://www.atih.sante.fr/sites/default/files/public/content/4713/vol2cmd23.pdf) | Z59 et Z75.1 classés en 23M06 | 
| ATIH, [facteurs socio-environnementaux, 2021](https://atih.sante.fr/sites/default/files/public/content/4193/fasciule_fse_concept_codage_v2021_vf.pdf) | Codes du logement et de l'attente d'une place | 

## Durée de séjour en médecine polyvalente

| Source | Résultat repris | 
|---|---|
| [Étude multicentrique du groupe SiFMI](https://www.sciencedirect.com/science/article/abs/pii/S0248866318311093), médecine interne et polyvalente | 7,96 jours en moyenne | 
| [Création d'un service de médecine polyvalente](https://hal.univ-lorraine.fr/hal-01931854/document), Université de Lorraine | 8,22 jours en moyenne, médiane 7 jours ; pneumopathie en premier diagnostic | 

## Cours

- Synthèse personnelle de PMSI, M2 2026-2027, d'après les cours de Sahar Bayat (EHESP, MCO) et de Patrick Le Gac (UGECAM, SMR).

## Polices

- [Inter](https://github.com/rsms/inter) et [Space Grotesk](https://github.com/floriankarsten/space-grotesk), licence SIL Open Font License 1.1, intégrées dans `index.html`.

## Ce qui n'a pas de source

Ces valeurs sont des hypothèses, modifiables dans l'outil : répartition des motifs de séjour, remplissage à 80 %, un jour vide entre deux patients, sévérité et groupe SMR par défaut, 10 patients par an, budget de 60 000 €.
