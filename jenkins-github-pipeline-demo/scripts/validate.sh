#!/usr/bin/env bash
set -euo pipefail

echo "Validating repository structure..."
for required_file in Jenkinsfile README.md; do
    if [[ ! -f "${required_file}" ]]; then
        echo "ERROR: Missing required file: ${required_file}"
        exit 1
    fi
done

echo "All required files are present. Validation passed."
