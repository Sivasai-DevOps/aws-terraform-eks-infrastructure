#!/bin/bash

set -euo pipefail

echo "Initializing Terraform..."

terraform init

echo "Validating Terraform..."

terraform validate

echo "Planning infrastructure..."

terraform plan \
  -var-file=environments/dev/terraform.tfvars \
  -out=tfplan

echo "Review the plan before applying."

terraform apply tfplan

echo "Updating EKS kubeconfig..."

CLUSTER_NAME=$(terraform output -raw eks_cluster_name)

REGION=$(terraform output -raw aws_region 2>/dev/null || echo "ap-south-1")

aws eks update-kubeconfig \
  --region "$REGION" \
  --name "$CLUSTER_NAME"

echo "Checking Kubernetes nodes..."

kubectl get nodes

echo "Infrastructure deployment completed!"
