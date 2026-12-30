# Atelier DevOps - Aya Sahmoudi et Malak Mendari

API Flask de gestion de tâches en mémoire, conteneurisée avec Docker et supervisée par Prometheus.

## Exécution locale

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
pytest --cov=app --cov-fail-under=70
ruff check .
pre-commit install
pre-commit run --all-files
```

## API

- GET /health : état de santé
- GET /tasks : liste des tâches
- POST /tasks : ajout (JSON title)
- PUT /tasks/<id>/done : terminer une tâche
- GET /metrics : métriques Prometheus
- GET /about : équipe et version

## Docker et supervision

```bash
docker compose up -d --build
docker compose ps
curl http://127.0.0.1:5000/health
curl http://127.0.0.1:5000/about
curl http://127.0.0.1:9090/api/v1/query?query=up
```

Application sur 5000, Prometheus sur 9090. Dans Prometheus, la requête `up` doit valoir 1 lorsque Flask répond. Le réseau local est privé ; ne pas exposer la clé de démonstration.

## Terraform

```bash
cd infra
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply -auto-approve
curl http://127.0.0.1:8080/health
terraform workspace new production
terraform apply -auto-approve -var="environment=production" -var="external_port=8081"
curl http://127.0.0.1:8081/health
terraform destroy -auto-approve -var="environment=production" -var="external_port=8081"
terraform workspace select default
terraform destroy -auto-approve
```

Pour une image publiée, passer `-var="image=ghcr.io/sahmoudiaya/devops-tp-aya-malak:SHA"`. Définir une clé réelle via TF_VAR_secret_key hors démonstration ; ne jamais versionner les fichiers tfstate.

## Pipeline CI/CD

Les PR vers develop/main exécutent qualité (Ruff, Pytest, Bandit, pip-audit), sécurité (Gitleaks, Trivy), build Docker et validation Terraform. Sur push main, publication GHCR avec SHA et latest, puis déploiement temporaire depuis le SHA, healthcheck et destruction. La fusion exige une approbation et les checks requis.

## Retour arrière

Utiliser le SHA de la version stable avec Terraform, vérifier /health puis détruire les ressources de démonstration. Surveiller `up` pendant un arrêt/redémarrage Docker Compose. La publication et la release nécessitent une CI distante verte.
