output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "The ID of the Payday VPC"
}

output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "List of public subnet IDs"
}

output "private_subnet_ids" {
  value       = module.vpc.private_subnet_ids
  description = "List of private subnet IDs"
}

output "cluster_id" {
  value       = module.eks.cluster_id
  description = "The ID of the EKS cluster"
}

output "cluster_endpoint" {
  value       = module.eks.cluster_endpoint
  description = "The endpoint of the EKS cluster"
}

output "cluster_certificate_authority_data" {
  value       = module.eks.cluster_certificate_authority_data
  description = "The certificate authority data for the EKS cluster"
}

output "node_security_group_id" {
  value       = module.eks.node_security_group_id
  description = "Security group ID for worker nodes"
}

