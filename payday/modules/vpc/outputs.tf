output "vpc_id" {
  value       = aws_vpc.payday_vpc.id
  description = "The ID of the Payday VPC"
}

output "public_subnet_ids" {
  value       = [aws_subnet.public_subnet_a.id, aws_subnet.public_subnet_b.id]
  description = "List of public subnet IDs"
}

output "private_subnet_ids" {
  value       = [aws_subnet.private_subnet_a.id, aws_subnet.private_subnet_b.id]
  description = "List of private subnet IDs"
}
