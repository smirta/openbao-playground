# Usage

## Requirements

- [kind](https://kind.sigs.k8s.io/)
- [helm](https://helm.sh/)

## Setup

1. Install Kind and kubectl.
2. Run `bash scripts/setup-kind.sh` to create the local cluster.

## Deploy

Run `bash scripts/deploy.sh` to apply the OpenBao and Dex manifests.

## Teardown

Run `bash scripts/teardown.sh` to delete the Kind cluster.
