#!/bin/bash

set -euo pipefail

echo "WARNING: This will destroy the Terraform-managed infrastructure."

read -r -p "Are you sure? Type DESTROY to continue: " confirmation

if [[ "$confirmation" != "DESTROY" ]]; then
    echo "Destroy cancelled."
    exit 1
fi

terraform destroy \
  -var-file=environments/dev/terraform.tfvars

echo "Infrastructure cleanup completed."
