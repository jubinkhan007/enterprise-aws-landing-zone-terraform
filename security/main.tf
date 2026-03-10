terraform {
  required_version = ">= 1.0"

  backend "s3" {
    # bucket         = "your-state-bucket-name"
    # key            = "security/terraform.tfstate"
    # region         = "us-east-1"
    # dynamodb_table = "your-lock-table-name"
    # encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# GuardDuty - Master setup in Security Account
resource "aws_guardduty_detector" "main" {
  enable = true
}

# Security Hub - Enabled in the account
resource "aws_securityhub_account" "main" {}

# Standard Security Hub standards
resource "aws_securityhub_standards_subscription" "cis" {
  depends_on    = [aws_securityhub_account.main]
  standards_arn = "arn:aws:securityhub:::standards/aws-foundational-security-best-practices/v/1.0.0"
}

resource "aws_securityhub_standards_subscription" "pci" {
  depends_on    = [aws_securityhub_account.main]
  standards_arn = "arn:aws:securityhub:${var.region}::standards/pci-dss/v/3.2.1"
}
