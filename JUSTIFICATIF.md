# Justificatif du simulateur MCO vers SMR

> **Version d'essai, non validée.** Document personnel, non officiel, du 15 décembre 2026. Les montants sont des ordres de grandeur. Ils doivent être vérifiés par un DIM avant tout usage.

## 1. Ce que l'outil veut montrer

Un patient stable qui attend une place (EHPAD, logement, décision de tutelle) occupe un lit de MCO qui ne sert plus à personne d'autre.

**Résultat principal :** le transférer en SMR à J14 libère ce lit pour d'autres séjours. C'est cette réutilisation du lit qui justifie de demander des lits de SMR et une priorité pour ces patients.

Exemple : démence en attente d'EHPAD, 8 semaines, transfert à J14, lit rempli à 80 %.

- Gain pour le lit de MCO : **+11 458 €**.
- Recette du SMR, si le SMR appartient à l'établissement : **+8 215 €**.
- Total : **+19 673 €**.

## 2. Le raisonnement

1. **En MCO, un jour de plus ne rapporte pas plus d'argent, sauf au-delà d'un seuil assez lointain.** Ce seuil, la borne haute, dépend de la sévérité du séjour. Après lui, un supplément est payé par jour.
2. **En SMR, la recette suit le nombre de nuits.** Elle monte par paliers d'une semaine, puis par jour.
3. **Le lit de MCO libéré accueille de nouveaux séjours.** Chacun apporte son propre tarif.

## 3. Les règles de calcul

**MCO**, pour une durée de *n* jours :

```text
recette = forfait
        − (borne basse − n) × réduction par jour      si n < borne basse
        + (n − borne haute) × supplément par jour     si n > borne haute
```

**SMR**, pour *k* jours de présence :

| Durée | Recette |
|---|---|
| Avant la zone forfaitaire | tarif de zone basse, moins un retrait par jour manquant |
| Dans la zone forfaitaire | un à trois forfaits, un par semaine |
| Après la zone, jusqu'à 90 jours | dernier forfait, plus un supplément par jour |
| Après 90 jours | forfait hebdomadaire, compté ici au jour (forfait / 7) |

**Lit libéré :** les séjours du tableau 5 se suivent dans l'ordre, avec un jour vide avant chacun. Seuls les séjours entiers sont comptés. Leur total est multiplié par la chance de remplir le lit.

**Gain du lit de MCO** = forfait au jour du transfert + nouveaux séjours − recette du séjour resté en MCO. Les suppléments perdus sont donc déduits.

## 4. Exemple détaillé

Démence, GHM 01M072, 56 jours, transfert à J14, GMT du groupe 0127UC1.

| Étape | Calcul | Montant |
|---|---|---|
| Tout en MCO | 4 833,84 € + (56 − 29) × 145,45 € | 8 760,99 € |
| MCO jusqu'à J14 | forfait seul | 4 833,84 € |
| Nouveaux séjours | 3 757,21 € + 3 227,01 € + 5 595,86 € + 2 642,87 € + 4 008,82 € | 19 231,77 € |
| Remplissage à 80 % | 19 231,77 € × 0,80 | 15 385,42 € |
| **Gain du lit de MCO** | 4 833,84 € + 15 385,42 € − 8 760,99 € | **11 458,27 €** |
| SMR, 42 jours | 5 744,18 € + (42 − 28) × 176,48 € | 8 214,90 € |
| **Total si le SMR est à nous** | | **19 673,17 €** |

## 5. Les données utilisées

### Patient bloqué en MCO (tarifs publics 2026)

| Cas | GHM | Bornes basse / haute | Forfait | Supplément par jour |
|---|---|---|---|---|
| Démence, attente d'EHPAD | 01M072 | 5 / 29 | 4 833,84 € | 145,45 € |
| Korsakoff, devenir incertain | 20Z062 | 4 / 33 | 6 644,64 € | 90,81 € |
| Logement brûlé | 23M061 | – / 7 | 1 701,29 € | 175,35 € |
| AVC avec hémiplégie | 01M303 | – / 31 | 7 874,72 € | 127,52 € |
| Fracture du col du fémur | 08C492 | – / 18 | 7 497,55 € | 195,97 € |
| Patient âgé polypathologique | 05M093 | – / 24 | 5 595,86 € | 199,14 € |

### Le même patient en SMR (tarifs publics 2026)

| Cas | GME | Zone forfaitaire | Forfaits | Supplément par jour | Par jour après 90 j |
|---|---|---|---|---|---|
| Démence, attente d'EHPAD | 0127UC1 | 8 à 28 j | 2 595,44 € / 4 182,20 € / 5 744,18 € | 176,48 € | 191,09 € |
| Korsakoff, devenir incertain | 1909UB1 | 8 à 28 j | 2 323,19 € / 3 724,06 € / 5 100,21 € | 162,83 € | 189,49 € |
| Logement brûlé | 2309UA1 | 8 à 28 j | 1 718,32 € / 2 898,01 € / 3 895,56 € | 134,16 € | 165,51 € |
| AVC avec hémiplégie | 0147SB1 | 50 à 56 j | 11 737,72 € | 222,19 € | 249,28 € |
| Fracture du col du fémur | 0872TB1 | 22 à 42 j | 4 903,08 € / 6 177,46 € / 7 549,11 € | 176,06 € | 201,28 € |
| Patient âgé polypathologique | 0512TB1 | 15 à 35 j | 3 250,82 € / 4 453,62 € / 5 682,51 € | 159,73 € | 197,31 € |

### Séjours qui remplissent le lit (« service type »)

| Motif | GHM | Durée moyenne | Tarif |
|---|---|---|---|
| Pneumonie | 04M052 | 7 j | 3 757,21 € |
| Infection urinaire | 11M042 | 5 j | 3 227,01 € |
| Insuffisance cardiaque | 05M093 | 12 j | 5 595,86 € |
| Symptômes neurologiques | 01M35Z | 5 j | 2 642,87 € |
| BPCO surinfectée | 04M202 | 7 j | 4 008,82 € |
| Infection respiratoire | 04M073 | 12 j | 7 354,07 € |
| Diabète | 10M022 | 6 j | 3 297,42 € |
| Infection de la peau | 09M052 | 6 j | 3 449,89 € |
| Insuffisance cardiaque | 05M092 | 8 j | 4 117,02 € |
| Septicémie | 18M073 | 13 j | 8 719,51 € |

Moyenne : 8,1 jours et 4 617 € par séjour. La littérature donne 7,96 jours (étude SiFMI, médecine interne et polyvalente) et 8,22 jours (un service lorrain). La répartition des motifs est une hypothèse.

## 6. Les résultats

Transfert à J14, lit rempli à 80 %, service type.

### Séjour bloqué de 8 semaines

| Cas | Tout en MCO | Séjours possibles | Gain du lit de MCO | Recette du SMR |
|---|---|---|---|---|
| Démence, attente d'EHPAD | 8 761 € | 5 | +11 458 € | +8 215 € |
| Korsakoff, devenir incertain | 8 733 € | 5 | +13 297 € | +7 380 € |
| Logement brûlé | 10 293 € | 5 | +8 021 € | +5 774 € |
| AVC avec hémiplégie | 11 063 € | 5 | +12 197 € | +9 860 € |
| Fracture du col du fémur | 14 944 € | 5 | +7 939 € | +7 549 € |
| Patient âgé polypathologique | 11 968 € | 5 | +9 013 € | +6 801 € |

### Séjour bloqué de 6 mois (180 jours)

| Cas | Tout en MCO | Séjours possibles | Gain du lit de MCO | Recette du SMR |
|---|---|---|---|---|
| Démence, attente d'EHPAD | 26 797 € | 18 | +41 639 € | +31 209 € |
| Korsakoff, devenir incertain | 19 994 € | 18 | +50 253 € | +29 597 € |
| Logement brûlé | 32 037 € | 18 | +34 494 € | +24 792 € |
| AVC avec hémiplégie | 26 875 € | 18 | +44 602 € | +38 237 € |
| Fracture du col du fémur | 39 245 € | 18 | +31 855 € | +31 297 € |
| Patient âgé polypathologique | 36 662 € | 18 | +32 536 € | +29 463 € |

La recette du SMR ne s'ajoute que si le SMR appartient à l'établissement et que le lit aurait été libre.

### Même patient, même durée, sans transfert

Ici, le séjour se passe entièrement en MCO ou entièrement en SMR. L'outil affiche ce total dans son premier tableau, pour la durée choisie.

**8 semaines**

| Cas | Tout en MCO | Tout en SMR | Écart SMR − MCO | Une semaine de plus en MCO | Une semaine de plus en SMR |
|---|---|---|---|---|---|
| Démence, attente d'EHPAD | 8 761 € | 10 686 € | +1 925 € | +1 018 € | +1 235 € |
| Korsakoff, devenir incertain | 8 733 € | 9 659 € | +926 € | +636 € | +1 140 € |
| Logement brûlé | 10 293 € | 7 652 € | −2 641 € | +1 227 € | +939 € |
| AVC avec hémiplégie | 11 063 € | 11 738 € | +675 € | +893 € | +1 555 € |
| Fracture du col du fémur | 14 944 € | 10 014 € | −4 930 € | +1 372 € | +1 232 € |
| Patient âgé polypathologique | 11 968 € | 9 037 € | −2 932 € | +1 394 € | +1 118 € |

**6 mois (180 jours)**

| Cas | Tout en MCO | Tout en SMR | Écart SMR − MCO | Une semaine de plus en MCO | Une semaine de plus en SMR |
|---|---|---|---|---|---|
| Démence, attente d'EHPAD | 26 797 € | 33 884 € | +7 087 € | +1 018 € | +1 338 € |
| Korsakoff, devenir incertain | 19 994 € | 32 250 € | +12 256 € | +636 € | +1 326 € |
| Logement brûlé | 32 037 € | 27 109 € | −4 927 € | +1 227 € | +1 159 € |
| AVC avec hémiplégie | 26 875 € | 41 727 € | +14 852 € | +893 € | +1 745 € |
| Fracture du col du fémur | 39 245 € | 34 115 € | −5 130 € | +1 372 € | +1 409 € |
| Patient âgé polypathologique | 36 662 € | 32 226 € | −4 436 € | +1 394 € | +1 381 € |

À durée égale, le SMR est mieux payé pour la démence, le Korsakoff et l'AVC. Le MCO est mieux payé pour le logement brûlé, la fracture du fémur et le patient polypathologique. Ce sont des recettes : sans le coût réel d'une journée dans chaque service, on ne peut pas conclure sur la rentabilité.

### Après 3 mois : une journée et un mois

C'est le premier tableau de l'outil.

| Cas | Journée en MCO | Journée en SMR | Mois en MCO | Mois en SMR |
|---|---|---|---|---|
| Démence, attente d'EHPAD | 145 € | 191 € | 4 364 € | 5 733 € |
| Korsakoff, devenir incertain | 91 € | 189 € | 2 724 € | 5 685 € |
| Logement brûlé | 175 € | 166 € | 5 261 € | 4 965 € |
| AVC avec hémiplégie | 128 € | 249 € | 3 826 € | 7 478 € |
| Fracture du col du fémur | 196 € | 201 € | 5 879 € | 6 038 € |
| Patient âgé polypathologique | 199 € | 197 € | 5 974 € | 5 919 € |

### Cinq patients bloqués pendant 4 mois

Transfert à J14, lit rempli à 80 %, lit de MCO seul, sans la recette du SMR. Le poste de soignant est compté à 55 000 € par an, une hypothèse à remplacer par le coût réel de l'établissement.

| Cas | Gain par patient | Pour 5 patients | Postes de soignant |
|---|---|---|---|
| Démence, attente d'EHPAD | +29 287 € | 146 000 € | 2,7 |
| Korsakoff, devenir incertain | +34 623 € | 173 000 € | 3,1 |
| Logement brûlé | +23 936 € | 120 000 € | 2,2 |
| AVC avec hémiplégie | +31 174 € | 156 000 € | 2,8 |
| Fracture du col du fémur | +22 534 € | 113 000 € | 2,0 |
| Patient âgé polypathologique | +23 406 € | 117 000 € | 2,1 |

Ce sont des recettes. Les patients suivants ont aussi un coût, qui n'est pas déduit ici.

## 7. Ce qui peut faire tomber l'argument

### Le lit n'est pas rempli

Démence, 8 semaines, transfert à J14. Le lit de MCO est gagnant à partir d'environ **20 %** de remplissage.

| Remplissage | Gain du lit de MCO | Total avec le SMR |
|---|---|---|
| 0 % | −3 927 € | +4 288 € |
| 25 % | +881 € | +9 096 € |
| 50 % | +5 689 € | +13 904 € |
| 80 % | +11 458 € | +19 673 € |
| 100 % | +15 305 € | +23 520 € |

### Le séjour est de sévérité 4

Démence, 6 mois, transfert à J14. Le niveau 4 concerne les patients les plus lourds. La journée d'attente y est mieux payée en MCO : le gain vient alors seulement du lit libéré.

| Niveau | Seuil | Forfait | Supplément par jour | Gain du lit de MCO | Patient seul, MCO puis SMR, sans réutiliser le lit |
|---|---|---|---|---|---|
| 1 | J8 | 1 820,13 € | 143,51 € | +39 780 € | +7 386 € |
| 2 | J29 | 4 833,84 € | 145,45 € | +41 639 € | +9 246 € |
| 3 | J30 | 6 141,57 € | 92,60 € | +49 712 € | +17 319 € |
| 4 | J52 | 8 178,94 € | 307,21 € | +24 279 € | −8 114 € |

### Le SMR ne paie pas toujours mieux que le MCO

Ce que rapporte un jour d'attente de plus, au long cours :

| Cas | MCO, après le seuil | SMR, après 90 jours | Le plus élevé |
|---|---|---|---|
| Démence, attente d'EHPAD | 145,45 € | 191,09 € | SMR |
| Korsakoff, devenir incertain | 90,81 € | 189,49 € | SMR |
| Logement brûlé | 175,35 € | 165,51 € | MCO |
| AVC avec hémiplégie | 127,52 € | 249,28 € | SMR |
| Fracture du col du fémur | 195,97 € | 201,28 € | SMR |
| Patient âgé polypathologique | 199,14 € | 197,31 € | MCO |

L'affirmation « un patient bloqué est plus rentable en SMR » est donc vraie dans plusieurs cas, pas dans tous. L'argument le plus solide reste le lit de MCO libéré.

### Le SMR est déjà plein

Le patient bloqué y prend la place d'un autre. La recette du SMR n'est alors pas un gain. C'est pourquoi la demande porte sur des lits de SMR, et pas seulement sur une priorité.

## 8. Points de codage à faire valider

- **Z59 (logement) :** Z59.0 et Z59.13 mènent au groupe 23M06 en MCO et au groupe 2309 en SMR. Mais le guide SMR 2024 présente ces facteurs sociaux comme des diagnostics associés. Les placer en manifestation morbide principale est fragile.
- **Z75.1 (attente d'une place) :** utilisable au premier plan en SMR seulement si cette attente est l'unique motif du séjour.
- Le codage décrit la situation réelle du patient. Il ne se choisit pas pour atteindre un tarif.

## 9. Sources

La liste complète est dans [SOURCES.md](SOURCES.md).
