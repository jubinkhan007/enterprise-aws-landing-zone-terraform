variable "region" {
  description = "Primary AWS region"
  type        = string
  default     = "us-east-1"
}

variable "security_account_email" {
  description = "Email address for the security account"
  type        = string
}

variable "logging_account_email" {
  description = "Email address for the logging account"
  type        = string
}

variable "shared_services_email" {
  description = "Email address for the shared services account"
  type        = string
}

variable "dev_account_email" {
  description = "Email address for the dev account"
  type        = string
}

variable "staging_account_email" {
  description = "Email address for the staging account"
  type        = string
}

variable "prod_account_email" {
  description = "Email address for the prod account"
  type        = string
}
