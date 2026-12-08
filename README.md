Ce template est dérivé de la présentation de Romain Puyau ([Git](https://gitlab.insee.fr/pole-bpe/presentations-formations/presentation-quarto) et [Pages](https://pole-bpe.gitlab-pages.insee.fr/presentations-formations/presentation-quarto/)) et de sa conversion en [extension quarto](https://github.com/nicotlm/quarto-insee-extension/tree/dev_extension) par Nicolas Toulemonde.

Version du 7 décembre 2026.

# Modifications du modèle initial

## Simplification du projet

- Suppression des répertoires et fichiers inutiles
  - A la racine
    - `/data`
    - `/R`
    - `/img`
    - `/videos`
  - Dans `insee-clair/ressources` :
    - Logos de l'Insee hors DR AuRA et DG ;
    - Captures d'écran dans `open_document` ;
    - Logos au format `.jpg`
    - Pictogrammes
- Suppression de `renv`, la présentation n'incluant plus aucun code.
- Suppression des fichiers Quarto devenus inutiles : `_brand.yml`, `_variables.yml` et `params.yml`
- Réorganisation de l'arborescence et raccourcissement des noms de fichier.
- Ajout d'un script `.lua` pour éliminer les polices embarquées inutilisées.

⇒ Au total, passage de 20 à 2 Mo à peu près pour le fichier de sortie.

## Logos

- Les logos des réseaux sociaux pointent désormais vers les pages de la DR AuRA lorsqu'elles existent.
- Les logos des réseaux sociaux apparaissent uniquement sur la dernière diapositive.
- Il est possible de supprimer le logo Insee affiché en bas à gauche des arrière-plans (dupliqués avec et sans logo).

## Présentation

- Le titre de niveau 1 est remonté dans les diapos de contenu, pour laisser moins de vide.
  - Dans `_extensions\insee-clair\ressoruces\css\Insee_Commun.scss` : `.level2 { h2 { margin-top: 6%; } }` est remplacé par `.level2 { h2 { margin-top: 0%; } }`.
  - Cela ne laisse plus de place au-dessus pour le titre du chapitre ou un logo (le titre n'est abaissé que sur les diapos comportant un logo). C'est aussi redondant avec le style `{.rehausserContenuAvecTitre}` de `default.css`, mais plus simple à l'usage.

## Paramétrage

Deux options dans l'en-tête de `index.qmd` (voir `Guide_utilisation.md`) :

- `toc` : avec ou sans sommaire, diapos de chapitre et numérotation ;
- `logo-insee` : logo Insee en bas (arrière-plan) ou en haut (ajouté dans les notebooks).

# À faire

- Optimiser la présentation
  - Dans le sommaire, centrer verticalement les titres lorsque les chapitres sont ≤4
  - Permettre de régler la transparence des arrières-plans, diapo par diapo, lorsqu'ils interfèrent avec la lecture du texte
- Nouvelles fonctionnalités
  - Modifier le writer `.odt` pour qu'il imprime (seulement) les notes
- Bugs
  - Le logo en haut à droite des pages de chapitre apparaît trop haut lorsque le titre dépasse une ligne.
