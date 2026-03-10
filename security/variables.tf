variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "logging_bucket_name" {
  description = "Name of the centralized logging S3 bucket"
  type        = string
}
