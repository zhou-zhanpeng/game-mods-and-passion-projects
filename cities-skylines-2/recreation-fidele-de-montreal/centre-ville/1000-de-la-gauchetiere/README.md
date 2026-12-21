# Le 1000 De La Gauchetière · Centre-ville

[Blender](Le1000.blend) · [Archive FBX et textures](Le1000-CS2.zip) · [Fichiers individuels](Le1000/) · [Capacité](capacite.json)

![Tour et couronnement](Le1000.png)

La maquette reprend la hauteur de [205 mètres et les 51 étages annoncés](https://le1000.com/fr/le1000/location-espaces/). Les proportions du socle, de l’atrium et du toit sont approximatives. Les vitrines sont génériques.

Le gestionnaire indique [3 500 occupants](https://le1000.com/fr/le1000/location-espaces/locaux-a-louer/). Ce chiffre exclut de notre simulation les navetteurs de passage et ne constitue pas une capacité maximale réglementaire.

Le FBX contient 4 738 triangles et utilise deux textures de 256 × 256 pixels. Réimporté dans Blender, il reste à tester dans Cities: Skylines II. Les données de capacité sont descriptives et ne configurent pas automatiquement le jeu.

### Activités commerciales

Le [plan de la galerie](https://le1000.com/fr/plan-de-la-galerie/) recense 13 repères au rez-de-chaussée et un nettoyeur au tunnel Bonaventure. Les [restaurants](https://le1000.com/fr/manger/) et [commerces](https://le1000.com/fr/magasiner/) permettent de vérifier les activités. Les catégories sont interprétées pour la simulation. Les repères du plan ne sont pas des numéros de bail.

[Inventaire initial](commerces.json) · [Script de vérification](verifier-commerces.ps1)

Depuis ce dossier avec PowerShell 7, lancer `./verifier-commerces.ps1`. Le script compare les numéros et enseignes du plan public à la référence intégrée. Il signale les écarts pour vérification manuelle, sans modifier les fichiers. Il ne détecte pas les activités hors plan. Pour actualiser la référence après vérification, modifier le catalogue et la table de rapprochement du script ensemble, en conservant les identifiants stables.
