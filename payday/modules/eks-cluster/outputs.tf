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
  value       = aws_security_group.eks_nodes.id
  description = "Security group ID for worker nodes"
}
