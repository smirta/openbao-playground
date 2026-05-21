#!/usr/bin/env bash
set -euo pipefail

echo "Deleting Kind cluster openbao-playground..."
kind delete cluster --name openbao-playground

echo "Kind cluster deleted."
