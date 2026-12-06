#!/usr/bin/env bash
# Despliegue en Kubernetes (k3s). Se ejecuta en el servidor, dentro de ~/app.
set -euo pipefail

TAG="$(git rev-parse --short HEAD)"
DB_TAG="$(git log -1 --format=%h -- database)"
echo "Desplegando commit $TAG (imagen de BD: $DB_TAG)"

docker build -q -t reservavuelos-db:$DB_TAG ./database
docker build -q -t reservavuelos-backend:$TAG ./backend
docker build -q -t reservavuelos-frontend:$TAG ./frontend

for f in k8s/*.yaml; do
  if [[ "$f" == *01-db.yaml ]]; then t="$DB_TAG"; else t="$TAG"; fi
  sed "s/IMAGE_TAG/$t/g" "$f"
  printf '\n---\n'
done | kubectl apply -f -

kubectl -n reservavuelos rollout status deployment/db --timeout=300s
kubectl -n reservavuelos rollout status deployment/backend --timeout=300s
kubectl -n reservavuelos rollout status deployment/frontend --timeout=300s
kubectl -n reservavuelos get pods