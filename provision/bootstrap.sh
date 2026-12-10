#!/usr/bin/env bash
# Installs Ansible, which then provisions the dev tools (see playbook.yml).
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y --no-install-recommends ansible ca-certificates curl gnupg
