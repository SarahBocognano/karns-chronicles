# Notes de travail : publication et retours de jeu

Point au 2 décembre 2026, pour reprendre dans une nouvelle session.

## Objectif

Phase 5 de la roadmap Notion : rendre la démo jouable en ligne, sur ordinateur, téléphone et tablette, avec une page de présentation mise à jour automatiquement. Ensuite, corriger les retours faits en jouant à la version web.

Site en ligne : https://sarahbocognano.github.io/karns-chronicles/

## Décisions prises

### Version web

- **Une version web, pas d'APK** pour l'instant. Un APK Android reste possible plus tard, avec les mêmes contrôles tactiles.
- **Écran en 16:9 fixe sur le web** (`window/stretch/aspect.web="keep"`) : l'interface est prévue pour 1920 × 1080 et restait collée à gauche sur les écrans plus larges. Sur ordinateur, `expand` ne change pas.
- **Rendu** : le web passe tout seul en *Compatibility* (WebGL 2), par le réglage `rendering_method.web`.
- **Son mixé par le jeu** (`audio/general/default_playback_type.web=0`, mode *Stream*). Le mode *Sample*, par défaut sur le web, ne suivait pas les fondus de volume et le jeu restait muet. Risque : des grésillements si le jeu ralentit. Le remède serait le build multi-thread (option « SharedArrayBuffer » sur itch.io), non nécessaire pour l'instant.
- **Build en un seul fil d'exécution** : aucun en-tête serveur particulier, et il se dépose tel quel sur GitHub Pages.
- **Pas d'option Quitter** sur l'écran titre en version web.
- **Fichiers exclus de l'export** : les planches de portraits inutilisées `assets/portrait/1.png`, `2.png`, `3.png` et `forgeron_dialog(2).png`, ainsi que `tools/` et `docs/`. Le build fait environ 80 Mo à télécharger.

### Contrôles tactiles (`scripts/tactile.gd`)

- **Les boutons envoient les touches du clavier** : chaque bouton envoie la même touche (flèches, Entrée, Échap, M), donc aucun script du jeu n'a eu à changer.
- **Disposition** : la croix est à gauche. À droite, les boutons forment un arc : B en bas à gauche, Grimoire au-dessus entre A et B, A à droite, Carte au-dessus de A. Les contrôles ont été réduits d'un tiers après un essai sur téléphone.
- **Rôle de chaque bouton** :
  - B revient en arrière et ferme les menus, sans jamais ouvrir le grimoire. Il envoie Échap marqué `retour_seul`, que `menu_pause.gd` ignore pour l'ouverture.
  - Le bouton Grimoire l'ouvre.
- **Quand ils s'affichent** :
  - sur téléphone et tablette (tags `web_android` / `web_ios`), dès le lancement ;
  - sur ordinateur, seulement après un contact du doigt ;
  - ils se cachent dès qu'on joue au clavier.
- **Portrait** : un message « Tourne ton appareil » s'affiche, seulement sur téléphone et tablette.
- **Aides à l'écran** : au tactile, elles disent A et B au lieu d'Entrée et Échap (`Tactile.hint`).

### Site et déploiement

- **Hébergement sur GitHub Pages** plutôt que Vercel : l'export Godot doit de toute façon passer par GitHub Actions, et Pages est gratuit pour un dépôt public. Pages est activé avec la source « GitHub Actions ».
- **Déploiement** : le workflow `.github/workflows/site-web.yml` se lance à chaque push sur `main`. Il installe Godot 4.7.2 et ses modèles web (mis en cache), exporte le jeu dans `jeu/`, ajoute la page du dossier `site/`, puis publie.
- **La page** tient sur une seule page : accueil, lecteur, le monde, Zylrak et Ysolde, ce qui t'attend, galerie, commandes au clavier et au doigt, crédits.
- **Chargement du jeu** : il ne se charge qu'au clic, pour ne pas imposer 80 Mo à chaque visite.
- **Plein écran** : « Jouer maintenant » et « Lancer le jeu » lancent le jeu en plein écran.
  - Sur Android, l'écran bascule aussi en paysage.
  - Sur iPhone, Safari ne le permet pas : le jeu s'ouvre en page entière.
  - Sur ordinateur, dans Chrome et Edge, Échap reste la touche du grimoire ; on quitte le plein écran en le maintenant.

### Retours de jeu

- **Le chien s'appelle Stone**. Seuls les noms affichés au joueur ont changé : les fichiers et les nœuds gardent « crouton » (ex. `chien_crouton.png`, `CroutonGrange`).
- **Quand un monstre frappe**, on entend le même coup d'épée que Zylrak. Les sons `touche_heros_*` sont supprimés.
- **Énigme de la porte** : les pierres arrivent en désordre, jamais déjà rangées dans l'ordre de la Chronique.
- **Devant la porte ouverte du temple**, plus de dialogue (« Il fait noir comme dans un four » est supprimé).
- **Ysolde annonce sa montée de niveau** comme Zylrak, avec ses gains exacts.
- **Auberge** : un lit à l'étage, 5 écus la nuit, qui remet PV et PM au maximum et soigne le venin. Rien à payer si tout le monde est déjà en pleine forme.

## Fichiers touchés

### Version web, tactile et site (PR #36, puis #37 et #38)

- `export_presets.cfg` (preset Web, désormais suivi par git), `.gitignore` (`build/*`, `!build/.gdignore`, `_site/`), `build/.gdignore`
- `project.godot` : autoload `Tactile`, réglages `.web` (fenêtre, format de l'écran, son)
- `scripts/tactile.gd` (nouveau), `scripts/ui/menu_pause.gd`
- Aides A/B : `scripts/ui/intro.gd`, `boutique.gd`, `panneau_contrats_ui.gd`, `scenes/maps/dalles_menu.gd`
- `scripts/ui/ecran_titre.gd` : pas de Quitter sur le web
- `site/index.html`, `site/style.css`, `site/img/` (captures et portraits en WebP, `apercu.jpg`), `site/.gdignore`
- `.github/workflows/site-web.yml`
- `README.md` : sections « Version web » et « Le site en ligne », commandes au doigt

### Retours de jeu (PR #37)

- Escalier des jumelles : `scenes/maps/VillageV2Map.tscn` (nouveau calque `Escalier`) et `tools/make_village_v2.gd`
- Armoire d'Aelis : `scenes/maps/MaisonAelisMap.tscn` et `tools/make_interieurs.gd`
- Stone : les dialogues dans `resources/dialogues/pepin/` et `resources/dialogues/voleur/`, `scenes/maps/voleur/cachette.gd`, `flair_chien.gd`, `map_camera_zoom.gd`, `scripts/characters/chien_compagnon.gd`, `scripts/player_data.gd`, `scripts/cutscene.gd`
- Combats : `scenes/battle/battle.gd`, `scripts/sons.gd`
- Porte du temple : `scenes/maps/temple_scenario.gd`, `scenes/maps/RuinesParvisMap.tscn` ; `resources/dialogues/ruines/porte_ouverte.tres` supprimé
- Lit de l'auberge : `scenes/maps/lit_auberge.gd` (nouveau), `scenes/maps/AubergeEtageMap.tscn`

### En local seulement

`tools/dev/` est exclu de git par `.git/info/exclude` :

- `test_temple.gd` et `test_enigme.gd` sont adaptés au dialogue supprimé et aux pierres en désordre (le test de l'énigme les pose par leur nom) ;
- `make_dialogues_enigme.gd` et `make_ruines2.gd` ne créent plus le dialogue de la porte ouverte ;
- les générateurs et tests du voleur (`make_dialogues_voleur.py`, `draw_voleur.gd`, `test_voleur.gd`) utilisent le nom Stone.

### Notion

- Phase 5 : « Build jouable » et « Page de présentation » cochés.
- Croûton renommé Stone, dans la page principale et dans « Contrats d'Eclatvin ».

## État

- Tout est fusionné sur `main` (dernier commit de fusion `130925a`, PR #38), et le site est à jour.
- Les 13 tests passent sans échec (les 12 habituels et l'énigme de la porte, 248 vérifications).

## Ce qui reste à faire

1. **Menu des talents « un peu coupé »** : pas compris, pas corrigé. Sur la capture de l'utilisatrice comme sur un rendu en jeu, le cadre et les trois lignes sont entiers. Il faut une capture de tout l'écran, ou savoir où ça coupe.
2. **Essayer sur un vrai téléphone** : le plein écran au clic sur Jouer (non vérifiable dans le navigateur de l'app), la taille des contrôles, et le son (grésillements possibles en mode *Stream*).
3. **Trailer ou gif de présentation** : dernier point de la Phase 5 de la roadmap.
4. **À voir** :
   - Alléger le build : convertir les musiques WAV en OGG ferait gagner environ 12 Mo.
   - Licences : le dépôt public contient les fichiers bruts des musiques achetées sur GameDev Market, dont la licence interdit en général de redistribuer les fichiers sources.
   - APK Android plus tard, avec les mêmes contrôles tactiles.
   - Auteur des « 96 Extra SFX » à confirmer dans les crédits (supposé Chequered Ink).

## Pour tester en local

```bash
godot --headless --path . --export-release "Web" build/web/index.html
rm -rf build/site && mkdir -p build/site && cp -R site/. build/site/ && cp -R build/web/. build/site/jeu/
python3 -m http.server 8061 --directory build/site
```

Tests du jeu : `zsh tools/dev/run_test.sh <test> 300`. Les tests partagent un fichier temporaire : ne jamais en lancer deux en même temps.
