module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = var.vpc_name
  cidr = var.vpc_cidr

  azs             = var.availability_zones
  private_subnets = var.private_subnets
  intra_subnets   = var.intra_subnets

  enable_nat_gateway     = false # Private only requirement
  single_nat_gateway     = false
  enable_dns_hostnames   = true
  enable_dns_support     = true

  manage_default_network_acl = true
  default_network_acl_tags   = { Name = "${var.vpc_name}-default" }

  manage_default_route_table = true
  default_route_table_tags   = { Name = "${var.vpc_name}-default" }

  manage_default_security_group = true
  default_security_group_tags   = { Name = "${var.vpc_name}-default" }

  tags = {
    Terraform   = "true"
    Environment = var.vpc_name
  }
}
