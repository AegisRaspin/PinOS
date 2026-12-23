#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOGO="${PINOS_LOGO:-$(dirname -- "${BASH_SOURCE[0]}")/pinos-icon.svg}"
chafa --size 34x17 "$LOGO"

echo
echo "OS: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Shell: $(basename "$SHELL")"
