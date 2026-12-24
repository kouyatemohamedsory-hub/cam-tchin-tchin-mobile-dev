# CAM TCHIN TCHIN V10 : rapport

Base : le dépôt `cam-tchin-tchin-mobile-dev`. Le dépôt public n'a pas été modifié (il a seulement été lu pour comparer).
Rien n'est encore en ligne : il faut envoyer les fichiers (voir Déploiement).

## Terminé et testé (Chromium, ordinateur + iPhone 13 et Pixel 7 simulés)
- Sélection des 12 communes et de l'ALL STAR (Yopougon reste bien Yopougon).
- Joystick, sprint en même temps que le joystick, tir, passe, powershot, pause (testés sur la version iPhone simulée).
- ALL STAR choisissable en match libre, avec logo, fiche des 5 joueurs et usage du powershot.
- Mode histoire : texte et objectif à chaque étape, étoiles (36 au total), passage à l'étape suivante après victoire.
- Multijoueur, deux navigateurs en réseau local : salon, code, choix d'équipe, lancement, score, pause, fin, abandon.
- Base de données (PostgreSQL local, authentification simulée) : le joueur ne peut plus écrire ses statistiques ; deux matchs à moins de 90 s sont refusés.

## Équilibrage mesuré (ordinateur contre ordinateur, matchs de 3 min)
- Contre l'ALL STAR : 17 % de victoires sur 200 matchs (réglage de la finale). Ce n'est PAS le taux de vrais joueurs, qui ont en plus le sprint et le powershot. L'objectif de 20 % reste à vérifier avec eux.
- Communes au niveau Normal : de 40 à 75 % de victoires selon l'équipe (40 matchs chacune), Port-Bouët, Treichville et Yopougon ensuite réajustés entre 49 et 64 % (100 matchs). Adversaire : Cocody (Plateau pour Cocody).
- Abobo contre Cocody, Normal : 5,8 buts par match avant, 7,8 après réglage (gardien moins fort, capacités actives).

## Terminé mais non testé sur appareil réel
- Vrai iPhone / Safari, vrai Android, Firefox.
- Sons, et mouvements de bras à l'oeil (le code les anime, je n'ai pas observé l'animation image par image).
- Bonus du powershot tiré depuis le camp adverse (plus rapide, arrêté 1 fois sur 10 au lieu de 3 sur 10).
- Effet visible de chaque capacité prise séparément.

## Partiel
- Multijoueur entre deux réseaux différents (4G/Wi-Fi) : non testé. Certains réseaux mobiles exigent un serveur relais TURN, non configuré.
- Comptes par e-mail et classement en ligne : code écrit, jamais essayé contre un vrai projet Supabase.
- Anti-triche : un joueur peut encore déclarer de faux résultats (un toutes les 90 s). Seul un serveur qui arbitre les matchs l'empêcherait.
- Les tournois ne comptent pas à part dans le classement.

## Pas fait : il me faut ta réponse
- Logos des 12 communes : je n'en ai trouvé aucun dans les deux dépôts. Envoie-les, ou dis-moi d'en créer.
- "Six joueurs et remplacements" : le jeu est en 5 contre 5 sans remplaçants. 6 sur le terrain, ou 5 + 1 remplaçant ?
- Sons "ivoiriens" plus riches : les sons actuels sont conservés, pas retravaillés.

## Services et coûts
- GitHub Pages, Supabase (offre gratuite) et le service public PeerJS : gratuits à ce stade ; vérifier les limites actuelles sur leurs sites.
- Relais TURN : inscription chez un fournisseur, gratuit ou payant selon le volume. Il se branche via `window.CTT_PEER_OPTIONS`.

## Déploiement
1. Sur GitHub, ouvre `cam-tchin-tchin-mobile-dev` > Add file > Upload files.
2. Envoie `index.html`, `schema.sql` et ce rapport à la racine, puis Commit. L'ancienne version reste dans l'historique.
3. Ne remplace pas `supabase-config.js`.
4. Supabase : SQL Editor > exécute tout `schema.sql` (les données existantes sont gardées). Active "Anonymous sign-ins".
5. Pour les comptes e-mail : Authentication > URL Configuration, ajoute l'adresse du site de développement.
6. Renseigne `supabase-config.js` avec l'URL et la clé Publishable (jamais la clé service_role).
