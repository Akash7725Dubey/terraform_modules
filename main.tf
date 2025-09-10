module "vpc" {
  source = "./modules/vpc"

  cluster_name         = var.cluster_name
  vpc_cidr             = var.vpc_cidr
  private_subnet_cidrs = var.private_subnet_cidrs
  public_subnet_cidrs  = var.public_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_vpc_endpoints = var.enable_vpc_endpoints
  tags                 = var.tags
}

module "iam" {
  source = "./modules/iam"

  cluster_name = var.cluster_name
  tags         = var.tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name               = var.cluster_name
  cluster_version            = var.cluster_version
  vpc_id                     = module.vpc.vpc_id
  private_subnet_ids         = module.vpc.private_subnet_ids
  cluster_iam_role_arn       = module.iam.cluster_iam_role_arn
  node_iam_role_arn          = module.iam.node_iam_role_arn
  endpoint_private_access    = var.endpoint_private_access
  endpoint_public_access     = var.endpoint_public_access
  enabled_cluster_log_types  = var.enabled_cluster_log_types
  tags                       = var.tags

  depends_on = [module.vpc, module.iam]
}