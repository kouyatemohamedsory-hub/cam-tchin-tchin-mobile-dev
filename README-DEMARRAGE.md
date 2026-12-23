# CAM TCHIN TCHIN V10 — version mobile DEV

## Ce que contient cette livraison

- `index.html` : jeu et menu avec gestion tactile renforcée (touchend, pointerup et click), sans dépendre du chargement du moteur 3D pour mémoriser les choix.
- `supabase-config.js` : configuration publique à compléter après création du projet Supabase.
- `supabase/schema.sql` : tables, index et règles RLS pour profils, résultats et classement communautaire.
- Le jeu continue à fonctionner en local si Supabase n'est pas encore configuré.

Cette archive est une version de développement. Elle ne modifie pas le site public existant et ne contient aucune clé secrète.

## 1. Pourquoi ne plus transférer le fichier HTML par WhatsApp

Sur iPhone, l'ouverture d'un fichier HTML transmis comme pièce jointe peut passer par un aperçu ou un contexte local qui ne se comporte pas comme un vrai site web. Pour tester correctement le jeu, il faut le servir en HTTPS depuis GitHub Pages. Ouvre ensuite l'adresse du site dans Safari, pas le fichier reçu sur WhatsApp.

## 2. Créer la base Supabase gratuite

1. Crée un projet sur Supabase et choisis le plan gratuit. Aucun paiement n'est requis pour cette préparation.
2. Dans le projet, ouvre `SQL Editor` > `New query`.
3. Copie tout le contenu de `supabase/schema.sql`, colle-le dans l'éditeur et clique sur `Run`.
4. Dans `Authentication` > `Sign In / Providers` (le nom peut légèrement varier), active les connexions anonymes / Anonymous sign-ins.
5. Dans `Project Settings` > `API Keys` ou le panneau `Connect`, copie :
   - l'URL du projet (`Project URL`)
   - la clé `Publishable` qui commence par `sb_publishable_` (ou l'ancienne clé `anon` si l'interface ne propose pas encore la nouvelle).
6. Ouvre `supabase-config.js` et remplace les deux champs vides :

```js
window.CTT_SUPABASE_CONFIG = {
  url: "https://TON-PROJET.supabase.co",
  anonKey: "sb_publishable_TA_CLE_PUBLIQUE"
};
```

La clé Publishable/anon est faite pour être utilisée dans le navigateur. Ne copie JAMAIS une clé `Secret`, `sb_secret_...` ou `service_role` dans le jeu, GitHub, WhatsApp ou ce chat.

## 3. Publier sur GitHub Pages sans toucher à la version publique

**Pour protéger le site public, crée un deuxième dépôt de test.** GitHub Pages n'héberge qu'un site par dépôt : changer sa branche source remplacerait le site publié.

1. Sur GitHub, crée un nouveau dépôt nommé `cam-tchin-tchin-mobile-dev`.
2. Laisse le dépôt public si tu utilises GitHub Free pour Pages (le site publié est public de toute façon).
3. Décompresse cette archive sur ton ordinateur.
4. Dans le nouveau dépôt `cam-tchin-tchin-mobile-dev`, ajoute à la racine les fichiers de l'archive :
   - `index.html`
   - `supabase-config.js`
   - le dossier `supabase/` avec `schema.sql`
   - `README-DEMARRAGE.md`
   - `RAPPORT-TESTS-STATIQUES.md`
5. Dans ce nouveau dépôt, ouvre `Settings` > `Pages`.
6. Dans `Build and deployment`, choisis `Deploy from a branch`, sélectionne `main`, puis `/(root)`, et clique `Save`.
7. Attends la fin du déploiement. L'adresse de test sera de la forme `https://TON-PSEUDO.github.io/cam-tchin-tchin-mobile-dev/`.
8. Ouvre cette adresse directement dans Safari sur l'iPhone. Ajoute éventuellement la page à l'écran d'accueil avec le menu de partage Safari.

Ne change pas les réglages Pages du dépôt `cam-tchin-tchin` existant et ne copie pas ces fichiers dans sa branche publique. On ne remplacera la version publique qu'après validation du test mobile et ton accord explicite.

## 4. Vérifier la connexion à la base

Sur le site HTTPS :

1. Ouvre le menu du jeu.
2. Dans `Profil & classement local`, le texte doit indiquer `Sauvegarde cloud connectée`.
3. Joue un match solo complet.
4. Après le match, le profil est envoyé à Supabase et le classement communautaire se recharge.
5. Dans Supabase > `Table Editor`, vérifie les lignes de `player_profiles` et `match_results`.

Si le texte dit que la base n'est pas configurée, vérifie `supabase-config.js`, l'URL et la clé Publishable. Si la connexion anonyme échoue, vérifie que `Anonymous sign-ins` est activé.

## 5. Limites importantes à connaître

- La progression locale reste disponible sans Internet. La synchronisation cloud est optionnelle.
- L'identité actuelle est un compte invité anonyme. Supabase précise qu'un compte anonyme ne survit pas à l'effacement des données du navigateur et n'est pas automatiquement récupéré sur un autre téléphone. Une vraie connexion par e-mail devra être ajoutée pour une synchronisation inter-appareils durable.
- Le classement est communautaire et indicatif : le navigateur envoie les résultats. Il n'est pas encore anti-triche ni arbitré par un serveur de match. Ne pas le présenter comme un classement compétitif officiel.
- Le multijoueur actuel reste fondé sur PeerJS/P2P ; cette base Supabase ne transforme pas à elle seule le jeu en serveur multijoueur autoritaire.
- Aucun test sur l'iPhone physique du propriétaire n'a été possible depuis cet environnement. Les contrôles statiques et la syntaxe JavaScript doivent être vérifiés avant publication, puis le test réel doit être fait sur le lien HTTPS.
