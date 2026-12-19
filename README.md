# AWS Terraform EKS Infrastructure Automation

## Project Overview

This project automates AWS infrastructure provisioning
using Terraform.

It creates a complete AWS EKS infrastructure with
networking, IAM, managed node groups and ECR.

## Architecture

Terraform
   |
   |-- VPC
   |-- Public Subnets
   |-- Private Subnets
   |-- Internet Gateway
   |-- NAT Gateway
   |-- IAM Roles
   |-- Amazon EKS
   |-- EKS Managed Node Group
   |-- Amazon ECR

## Technologies

- AWS
- Terraform
- Amazon VPC
- Amazon EC2
- Amazon EKS
- Amazon ECR
- IAM
- Jenkins
- AWS CLI
- Kubernetes
- Git and GitHub

## Project Features

- Infrastructure as Code
- Reusable Terraform modules
- VPC and subnet automation
- Public and private networking
- IAM role management
- EKS cluster provisioning
- Managed Kubernetes worker nodes
- ECR repository provisioning
- Jenkins-based Terraform automation
- Terraform validation and planning
- Approval-based infrastructure deployment

## Prerequisites

- AWS account
- Terraform 1.9+
- AWS CLI
- kubectl
- Jenkins
- Git

## AWS Authentication

Configure AWS credentials using an IAM role
or AWS CLI profile.

Do not commit AWS access keys to GitHub.

## Initialize Terraform

terraform init

## Format Terraform Files

terraform fmt -recursive

## Validate Configuration

terraform validate

## Create Infrastructure Plan

terraform plan \
  -var-file=environments/dev/terraform.tfvars

## Deploy Infrastructure

terraform apply \
  -var-file=environments/dev/terraform.tfvars

## Connect to EKS

aws eks update-kubeconfig \
  --region ap-south-1 \
  --name devops-eks-cluster

## Check EKS Nodes

kubectl get nodes

## Check EKS Cluster

kubectl cluster-info

## View ECR Repository

terraform output ecr_repository_url

## Destroy Infrastructure

terraform destroy \
  -var-file=environments/dev/terraform.tfvars

## Important

This project is designed for learning and portfolio
demonstration.

Review AWS costs before provisioning resources.
Use restricted IAM permissions and secure state storage.
