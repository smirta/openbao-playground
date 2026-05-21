#!/usr/bin/env bash
set -euo pipefail

if ! command -v helm >/dev/null 2>&1; then
  echo "helm is required but not installed."
  exit 1
fi

echo "Adding Helm repositories..."
helm repo add openbao https://openbao.github.io/openbao-helm 2>/dev/null || true
helm repo add dex https://charts.dexidp.io 2>/dev/null || true
helm repo update >/dev/null

echo "Deploying OpenBao..."
helm upgrade --install openbao openbao/openbao \
  --namespace openbao \
  --create-namespace \
  -f manifests/openbao.yaml

echo "Deploying Dex..."
helm upgrade --install dex dex/dex \
  --namespace dex \
  --create-namespace \
  -f manifests/dex.yaml

echo "Deployment completed."
