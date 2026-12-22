# Pétrole WTI : modèle à deux facteurs de Schwartz et Smith

Projet de groupe du cours *Marchés des matières premières* (Master 2 Ingénierie Économique et Financière, Université de Rennes, 2025-2026).
Auteurs : Marc-Allan Sery Monin, Ange Kouamé, Inès Tapoayi, Aquilas Yoboué, Yvan Wabo.

Le projet calibre le modèle de Schwartz et Smith (2000) sur les contrats à terme WTI (ticker CL, CME) et sépare le prix en un facteur court terme (écart transitoire, χ) et un facteur long terme (équilibre, ξ).

## Contenu

| Élément | Rôle |
|---|---|
| `schwartz_smith_oil.py` | Pipeline complet : nettoyage, piliers à 20/40/60 jours, filtre de Kalman, calibration par maximum de vraisemblance (L-BFGS-B), Monte Carlo, stress test, graphiques Plotly, export CSV |
| `RUN_ANALYSIS.bat` | Lancement sous Windows (vérifie Python, les librairies et le fichier de données) |
| `docs/Petrole_Analyse_de_marche.pdf` | Rapport : fonctionnement du marché et analyse empirique (courbe des futures, volumes, rendements, événements) |
| `docs/Documentation_Code.docx` | Documentation du code, fonction par fonction |
| `results/` | États filtrés (χ, ξ) et sous-ensemble de trajectoires simulées (février 2026) |

## Utilisation

1. Placer un fichier `Db_CL.xlsx` à côté du script, avec les colonnes `Date, Symbol, Open, High, Low, Close, Volume` (un contrat par ligne, symboles de type `CLG00`).
2. `pip install pandas numpy scipy matplotlib plotly openpyxl statsmodels`
3. `python schwartz_smith_oil.py` (ou `RUN_ANALYSIS.bat` sous Windows). Les graphiques HTML et les CSV sont écrits dans `outputs/`.

Le fichier de données n'est pas publié ici : ce sont des prix de marché dont je ne maîtrise pas la licence.

## Limites connues

- **Corrélation non simulée.** Le paramètre ρ est calibré, mais les trajectoires Monte Carlo et le stress test utilisent deux bruits indépendants.
- **Indicateurs de risque du CSV.** La VaR et la CVaR de `PowerBI_Oil_Metrics.csv` sont calculées sur la trajectoire médiane. Seul le graphique `04_risk_profile` les calcule sur la distribution des prix finaux, et c'est celui à retenir.
- **Construction des piliers.** L'interpolation utilise une fenêtre de lignes voisines et non les contrats d'une même date ; la maturité est approchée par le 1er du mois de livraison.
- **Horizon court.** Les piliers vont de 20 à 60 jours, donc le facteur long terme est faiblement identifié ; κ est borné entre 1,5 et 4 dans l'optimisation.
- **Qualité d'ajustement.** Le « backtest » est une mesure dans l'échantillon, pas une évaluation hors échantillon.
- La documentation décrit encore des piliers à 30/90/180/360 jours, version antérieure du code.

## Référence

Schwartz, E. et Smith, J. E. (2000), *Short-Term Variations and Long-Term Dynamics in Commodity Prices*, Management Science, 46(7), 893-911.
