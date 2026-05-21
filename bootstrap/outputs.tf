output "s3_bucket_name" {
  value       = aws_s3_bucket.payday_s3.id
  description = "The name of the S3 bucket"
}
