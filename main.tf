module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
}

module "eks" {
  source = "./modules/eks"

  project_name       = var.project_name
  kubernetes_version = var.kubernetes_version

  cluster_role_arn = module.iam.cluster_role_arn
  node_role_arn    = module.iam.node_role_arn

  private_subnet_ids = module.vpc.private_subnet_ids

  node_instance_types = var.node_instance_types

  desired_size = var.desired_size
  min_size     = var.min_size
  max_size     = var.max_size

  cluster_endpoint_public_access_cidrs = var.cluster_endpoint_public_access_cidrs

  depends_on = [
    module.iam,
    module.vpc
  ]
}

module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
}
