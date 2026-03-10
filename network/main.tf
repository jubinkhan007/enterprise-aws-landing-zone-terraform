terraform {
  required_version = ">= 1.0"

  backend "s3" {
    # bucket         = "your-state-bucket-name"
    # key            = "network/terraform.tfstate"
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

# Hub (Shared Services) VPC
module "vpc_hub" {
  source = "../modules/vpc"

  vpc_name           = "hub-vpc"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["${var.region}a", "${var.region}b", "${var.region}c"]
  private_subnets    = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  intra_subnets      = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]
}

module "vpc_staging" {
  source = "../modules/vpc"

  vpc_name           = "staging-vpc"
  vpc_cidr           = "10.2.0.0/16"
  availability_zones = ["${var.region}a", "${var.region}b", "${var.region}c"]
  private_subnets    = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
  intra_subnets      = ["10.2.10.0/24", "10.2.11.0/24", "10.2.12.0/24"]
}

module "vpc_prod" {
  source = "../modules/vpc"

  vpc_name           = "prod-vpc"
  vpc_cidr           = "10.3.0.0/16"
  availability_zones = ["${var.region}a", "${var.region}b", "${var.region}c"]
  private_subnets    = ["10.3.1.0/24", "10.3.2.0/24", "10.3.3.0/24"]
  intra_subnets      = ["10.3.10.0/24", "10.3.11.0/24", "10.3.12.0/24"]
}

# Transit Gateway in Hub
module "tgw" {
  source = "../modules/tgw"

  name = "main-tgw"
  vpc_attachments = {
    hub = {
      vpc_id       = module.vpc_hub.vpc_id
      subnet_ids   = module.vpc_hub.private_subnets
      dns_support  = true
      ipv6_support = false
    }
    dev = {
      vpc_id       = module.vpc_dev.vpc_id
      subnet_ids   = module.vpc_dev.private_subnets
      dns_support  = true
      ipv6_support = false
    }
    staging = {
      vpc_id       = module.vpc_staging.vpc_id
      subnet_ids   = module.vpc_staging.private_subnets
      dns_support  = true
      ipv6_support = false
    }
    prod = {
      vpc_id       = module.vpc_prod.vpc_id
      subnet_ids   = module.vpc_prod.private_subnets
      dns_support  = true
      ipv6_support = false
    }
  }
}

# Spoke VPCs (Dev, Staging, Prod - would normally be in different accounts)
# For this showcase, we'll define them here or show how they'd be linked.
# To properly show multi-account, we'd use multiple provider blocks.

provider "aws" {
  alias  = "dev"
  region = var.region
  # assume_role = { role_arn = "arn:aws:iam::DEV_ACCOUNT_ID:role/TerraformExecutionRole" }
}

module "vpc_dev" {
  source = "../modules/vpc"
  providers = { aws = aws.dev }

  vpc_name           = "dev-vpc"
  vpc_cidr           = "10.1.0.0/16"
  availability_zones = ["${var.region}a", "${var.region}b", "${var.region}c"]
  private_subnets    = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  intra_subnets      = ["10.1.10.0/24", "10.1.11.0/24", "10.1.12.0/24"]
}

# RAM share for TGW if multi-account (simulated here)
# resource "aws_ram_resource_share" "tgw" { ... }
