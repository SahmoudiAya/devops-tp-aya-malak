# Post-mortem : simulation de panne

## Contexte
Arrêt volontaire du service Flask dans Docker Compose, sur Codespaces. Aucun environnement réel ni donnée utilisateur impactés.

## Détection et rétablissement
- Avant : Prometheus up=1.
- Arrêt : docker compose stop app ; après deux intervalles de collecte, up=0.
- Rétablissement : docker compose start app ; up=1, GET /health renvoie status ok.

## Retour arrière
La tentative de retaguer l’ancienne image par son ID local a échoué (image non retrouvée). Reconstruction depuis le commit e609fb4, puis déploiement Terraform dans le workspace rollback sur 8082. GET /health a répondu status ok et terraform destroy a supprimé les trois ressources. Ceci valide le mécanisme local ; le rollback à partir du SHA publié GHCR reste à exécuter lorsque la CI et la release seront disponibles.

## Actions préventives
Conserver une image immuable par SHA dans GHCR, surveiller up, vérifier la santé après chaque déploiement, conserver une procédure de rollback et bloquer les fusions si la CI échoue.
