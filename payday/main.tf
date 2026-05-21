module "vpc" {
  source = "./modules/vpc"
}


module "eks" {
  source             = "./modules/eks-cluster"
  cluster_name       = var.cluster_name
  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids
  node_instance_type = var.node_instance_type
}

