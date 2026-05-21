module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.4"

  cluster_name    = var.cluster_name
  cluster_version = "1.33"
  vpc_id          = var.vpc_id
  subnet_ids      = var.private_subnet_ids
  enable_irsa     = true

  cluster_enabled_log_types = ["api", "audit"]

  eks_managed_node_groups = {
    general = {
      desired_size                  = 3
      max_size                      = 5
      min_size                      = 2
      instance_types                = [var.node_instance_type]
      subnets                       = var.private_subnet_ids
      additional_security_group_ids = [aws_security_group.eks_nodes.id]
      version                       = "1.33"
    }

    spot = {
      desired_size                  = 2
      max_size                      = 4
      min_size                      = 1
      instance_types                = ["t3.large"]
      capacity_type                 = "SPOT"
      subnets                       = var.private_subnet_ids
      additional_security_group_ids = [aws_security_group.eks_nodes.id]
      version                       = "1.33"
    }
  }

  cluster_addons = {
    coredns    = { most_recent = true }
    kube-proxy = { most_recent = true }
    vpc-cni    = { most_recent = true }
  }
}

# Custom SG for worker nodes
resource "aws_security_group" "eks_nodes" {
  vpc_id = var.vpc_id
  name   = "${var.cluster_name}-nodes-sg"

  ingress {
    description = "Allow pods to communicate with each other"
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    self        = true
  }

  ingress {
    description     = "Allow worker nodes to receive traffic from control plane"
    from_port       = 1025
    to_port         = 65535
    protocol        = "tcp"
    security_groups = [module.eks.cluster_security_group_id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
