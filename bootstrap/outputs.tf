output "state_bucket_arn" {
  value       = aws_s3_bucket.terraform_state.arn
  description = "The ARN of the S3 bucket used for Terraform state."
}

output "state_bucket_id" {
  value       = aws_s3_bucket.terraform_state.id
  description = "The ID of the S3 bucket used for Terraform state."
}

output "dynamodb_table_name" {
  value       = aws_dynamodb_table.terraform_locks.name
  description = "The name of the DynamoDB table used for state locking."
}

output "kms_key_arn" {
  value       = aws_kms_key.terraform_state.arn
  description = "The ARN of the KMS key used for encryption."
}
