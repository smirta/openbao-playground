# openbao-playground

OpenBao deployment for testing.

## Repository structure

- `LICENSE`
- `README.md`
- `kind-config.yaml`
- `manifests/`
  - `openbao.yaml`
  - `dex.yaml`
- `scripts/`
  - `setup-kind.sh`
  - `deploy.sh`
  - `teardown.sh`
- `docs/`
  - `architecture.md`
  - `usage.md`
- `.gitignore`
- `.github/workflows/ci.yml`

## Requirements

- [kind](https://kind.sigs.k8s.io/)
- [helm](https://helm.sh/)

## Quick start

1. Run `bash scripts/setup-kind.sh` to create the Kind cluster.
2. Run `bash scripts/deploy.sh` to apply the deployment manifests.
3. Run `bash scripts/teardown.sh` to delete the cluster when finished.

## Notes

This repository is a lightweight playground for deploying OpenBao on a local Kubernetes cluster managed by Kind.
