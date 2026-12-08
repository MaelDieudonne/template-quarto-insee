# Astuces

L'ensemble du template est porté par les fichiers `index.qmd` et \_`quarto.yml`, ainsi que par le répertoire `_extensions`.

Pour obtenir un unique fichier en sortie, plus simple à transmettre, il faut spécifier `embed-resources: true` dans l'en-tête du notebook principal (`index.qmd`) : cela rallonge considérablement la durée du traitement, il est donc conseillé de garder `embed-resources: false` pendant le développement.

# Options

Pour **supprimer la table des matières** et les diapos initiales des chapitres, dans les présentations courtes :

- Supprimer les titres de niveau 1 (`#`)
- Dans `index.qmd` ⇒ `custom-TOC = false`
- Dans `_quarto.yml` ⇒ dans format, supprimer `default` et dé-commenter `slide-level: 2` et `number-sections: false`
- Dans `_extensions\insee-clair\_extensino.yml` ⇒ `toc: false`

Pour **supprimer le logo Insee** en bas à gauche dans l'ensemble de la présentation :

- Dans `_extensions\insee-clair\_extension.yml` ⇒ remplacer toutes les occurrences de `avec_` par `sans_`
- Dans `_extensions\insee-clair\auto-colors.lua` ⇒ idem

Pour **ajouter le logo de la DR** en haut (à droite des diapos de titre, à gauche des diapos de contenu) (utiliser du code html plutôt que quarto permet d'éviter que les logos ne s'affichent lors de l'édition des notebooks) :

- Dans les diapos de titre, ajouter : `:::{.logoTopRightTitre}<img src="_extensions/insee-clair/ressources/logos/insee/DR_AuRA.png" alt="Logo AuRA"/>:::`
- Dans les diapos de contenu, ajouter : `:::{.logoTopLeftStandard} <img src="_extensions/insee-clair/ressources/logos/insee/DR_AuRA.png" alt="Logo AuRA"> :::`
