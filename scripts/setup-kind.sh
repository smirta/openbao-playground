#!/usr/bin/env bash
set -euo pipefail

echo "Creating Kind cluster for openbao-playground..."
kind create cluster --config kind-config.yaml --name openbao-playground

echo "Kind cluster created."
