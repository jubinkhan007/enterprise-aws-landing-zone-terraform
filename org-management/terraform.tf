terraform {
  required_version = ">= 1.0"

  backend "s3" {
    # These must be hardcoded or passed via -backend-config during init
    # bucket         = "your-state-bucket-name"
    # key            = "org-management/terraform.tfstate"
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
