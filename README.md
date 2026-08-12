# TD STATA — Analyse statistique complète

Travaux Dirigés · Économétrie / Statistique appliquée · Cycle ISE · ENEAM-RESA/UAC

## Contexte

Traitement de bout en bout d'une base de données d'élèves sous STATA, de l'apurement des données à la modélisation par régression, en passant par l'ensemble des étapes de l'analyse statistique descriptive et inférentielle.

## Contenu du dépôt

```
Dofiles/
  Stata_td.do                     # Script Stata complet (do-file)
Resultats/
  BaseConcat.dta                   # Base de données apurée (format Stata)
  BaseConcat_Final.xlsx             # Export Excel de la base finale
  Resultats_TD.smcl                  # Journal des résultats Stata
Graphiques/                          # 15+ graphiques générés (histogrammes, boxplots,
                                       nuages de points, diagrammes en barres...)
Travaux_stata_HOUNKPATIN.docx          # Rapport complet avec interprétation des résultats
```

## Étapes de l'analyse

1. **Création de l'environnement de travail** et importation des données
2. **Apurement** : gestion des doublons, valeurs manquantes et valeurs extrêmes, encodage des variables
3. **Statistiques descriptives univariées** (qualitatives et quantitatives)
4. **Statistiques descriptives bivariées** : tableaux de contingence, corrélations, régressions simples
5. **Statistiques descriptives tri-variées**
6. **Analyse inférentielle** : tests du Chi², tests de corrélation, ANOVA
7. **Régression linéaire** : analyse univariée puis modèle multivarié pour expliquer la performance scolaire

## Outils

STATA · Do-files · Régression linéaire simple et multivariée

---
Ariel Angelo Kolawolé HOUNKPATIN — Ingénieur Statisticien Économiste, ENEAM-RESA/UAC
