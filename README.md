# KreaNova Digital Studio — site vitrine

Site statique en HTML, CSS et JavaScript, sans installation. Ouvrir `index.html` dans un navigateur.

## Structure
| Fichier / dossier | Rôle |
|---|---|
| `index.html` | Contenu et structure de la page |
| `css/style.css` | Couleurs, typographie, adaptation tablette et téléphone |
| `js/config.js` | Coordonnées, réseaux sociaux, service de formulaires, mentions légales |
| `js/script.js` | Menu mobile, filtres, formulaires |
| `assets/images/` | Logos (fond clair et sombre), visuels du portfolio, image de partage |
| `assets/icons/` | Icône du site |
| `assets/fonts/` | Polices Poppins et Inter (licence libre OFL), hébergées avec le site |

## À faire avant la mise en ligne
1. Remplir `js/config.js` (téléphone, WhatsApp, e-mail, réseaux, responsable, hébergeur), puis tester chaque lien.
2. Remplacer le logo provisoire dans `assets/images/` et `assets/icons/favicon.svg` par le logo final.
3. Faire valider les textes (mission, vision, engagements, exemples), les prix et les mentions légales.
4. Compléter les outils réellement utilisés pour chaque projet de démonstration.

## Mises à jour
- **Texte ou prix** : modifier `index.html`. Les icônes sont définies en haut du `<body>`.
- **Nouveau projet** : copier un bloc `<article class="project">`, changer l'image, le texte et `data-poles`
  (`web`, `design`, `motion`, `office`). Garder la mention « Projet de démonstration » pour les projets fictifs.
- **Couleurs** : variables au début de `css/style.css`.

## Formulaires
Par défaut, le site prépare un message que le visiteur envoie par WhatsApp ou e-mail.
Pour un envoi direct, créer un formulaire sur un service tel que Formspree et coller son adresse dans
`serviceFormulaire`, puis faire un envoi réel de test.

## Mise en ligne
**Netlify (le plus simple)** : sur https://app.netlify.com/drop, glisser `KreaNova-mise-en-ligne.zip`
(ou un dossier avec les mêmes fichiers), puis se connecter ou créer un compte pour garder le site.
Choisir ensuite le nom du site dans les réglages. Pour mettre à jour : glisser la nouvelle version dans
la zone « Production deploys » du projet.

**GitHub Pages** : créer un dépôt vide, puis dans ce dossier :

    git init
    git add .
    git commit -m "Première version du site KreaNova"
    git branch -M main
    git remote add origin <adresse-du-depot>
    git push -u origin main

Dans le dépôt : Settings → Pages → Deploy from a branch → `main` / `(root)`.
Vérifier les conditions des offres au moment du déploiement.

## Référencement, une fois l'adresse connue
1. `python outils/definir_adresse.py https://votre-adresse` (ajoute l'URL canonique, l'image de partage,
   `sitemap.xml` et `robots.txt`).
2. Remettre en ligne.
3. Dans Google Search Console, ajouter une propriété « Préfixe de l'URL », valider avec la balise HTML
   proposée (à coller dans le `<head>` de `index.html`), puis envoyer `sitemap.xml`.
4. Mettre l'adresse du site sur les réseaux sociaux du studio et sur sa fiche d'établissement Google.

L'apparition dans Google n'est ni immédiate ni garantie.

## Portfolio
Chaque projet a une fiche (`<dialog>`) dans son bloc `<article>`. Pour un nouveau projet, copier le bloc
entier et donner un identifiant unique à la fiche (`data-open` et `id` identiques).
