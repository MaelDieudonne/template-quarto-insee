# Astuces

L'ensemble du template est porté par les fichiers `index.qmd` et \_`quarto.yml`, ainsi que par le répertoire `_extensions`.

Pour obtenir un unique fichier en sortie, plus simple à transmettre, il faut spécifier `embed-resources: true` dans l'en-tête du notebook principal (`index.qmd`) : cela rallonge considérablement la durée du traitement, il est donc conseillé de garder `embed-resources: false` pendant le développement.

# Options

Les deux principales options se règlent dans l'en-tête de `index.qmd`, sans toucher à l'extension :

```yaml
toc: true        # true (défaut) ou false
logo-insee: bas  # bas (défaut) ou haut
```

## Table des matières

Avec `toc: false`, pour les présentations courtes, sont automatiquement supprimés :

- le sommaire ;
- les diapos de chapitre (titres de niveau 1) : il n'est pas nécessaire d'effacer les titres `#`, mais tout contenu placé entre un titre `#` et la diapo suivante est également masqué ;
- la numérotation des diapos.

La page finale est conservée.

## Logos

- `logo-insee: bas` : le logo Insee figure en bas à gauche, dans l'arrière-plan des diapos de chapitre et de contenu.
- `logo-insee: haut` : ces arrière-plans sont sans logo, et les logos s'ajoutent en haut, diapo par diapo, dans les notebooks.

La diapo de titre et la page finale conservent leur logo dans les deux cas.

Pour **ajouter un logo en haut** (utiliser du code html plutôt que quarto permet d'éviter que les logos ne s'affichent lors de l'édition des notebooks), copier sous le titre de la diapo :

- Diapos de chapitre (logo à droite) :

```markdown
::: {.logoTopRightTitre}
<img src="_extensions/insee-clair/ressources/logos/insee/DR_AuRA.png" alt="Logo Insee Auvergne-Rhône-Alpes">
:::
```

- Diapos de contenu (logo à gauche, le titre est alors automatiquement abaissé) :

```markdown
::: {.logoTopLeftStandard}
<img src="_extensions/insee-clair/ressources/logos/insee/DR_AuRA.png" alt="Logo Insee Auvergne-Rhône-Alpes">
:::
```

Pour le logo de la direction générale, remplacer `DR_AuRA.png` par `DG_signature.png`.
