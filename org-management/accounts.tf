# Security & Logging Account
resource "aws_organizations_account" "security" {
  name      = "security-account"
  email     = var.security_account_email
  parent_id = aws_organizations_organizational_unit.security.id
}

resource "aws_organizations_account" "logging" {
  name      = "logging-account"
  email     = var.logging_account_email
  parent_id = aws_organizations_organizational_unit.security.id
}

# Infrastructure (Shared Services)
resource "aws_organizations_account" "shared" {
  name      = "shared-services"
  email     = var.shared_services_email
  parent_id = aws_organizations_organizational_unit.infrastructure.id
}

# Environment Accounts
resource "aws_organizations_account" "dev" {
  name      = "dev-account"
  email     = var.dev_account_email
  parent_id = aws_organizations_organizational_unit.dev.id
}

resource "aws_organizations_account" "staging" {
  name      = "staging-account"
  email     = var.staging_account_email
  parent_id = aws_organizations_organizational_unit.staging.id
}

resource "aws_organizations_account" "prod" {
  name      = "prod-account"
  email     = var.prod_account_email
  parent_id = aws_organizations_organizational_unit.prod.id
}
