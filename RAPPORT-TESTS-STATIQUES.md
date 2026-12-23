# Rapport de vérifications — CAM TCHIN TCHIN V10 Mobile DEV

- Syntaxe JavaScript : vérifiée avec `node --check` sur le script principal.
- Identifiants HTML : 74 identifiants relevés, aucun doublon.
- Sélection des communes : gestionnaires directs sur chaque bouton, avec `touchend`, `pointerup` (pointeur non tactile) et `click`, et déduplication des événements.
- Menu : `touch-action` global rendu permissif ; le menu garde son défilement vertical et les commandes de jeu conservent leurs gestes dédiés.
- Persistance du choix : le choix du menu est conservé dans `window.__cttMenuSelection` avant l'initialisation 3D ; le démarrage du moteur ne force plus Abobo.
- Supabase : intégration cliente et schéma SQL préparés ; connexion réelle non vérifiée faute d'URL et de clé appartenant au propriétaire.
- Test navigateur automatisé : non réalisé, car Chromium est bloqué par l'environnement (`ERR_BLOCKED_BY_ADMINISTRATOR`).
- Test physique iPhone/Safari : non réalisé. Il faut tester la branche HTTPS sur le téléphone.

Aucune fonctionnalité n'est déclarée validée sur iPhone tant que le test réel n'a pas été effectué.
