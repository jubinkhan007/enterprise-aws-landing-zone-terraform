output "organization_arn" {
  value = aws_organizations_organization.org.arn
}

output "security_account_id" {
  value = aws_organizations_account.security.id
}

output "logging_account_id" {
  value = aws_organizations_account.logging.id
}

output "dev_account_id" {
  value = aws_organizations_account.dev.id
}

output "staging_account_id" {
  value = aws_organizations_account.staging.id
}

output "prod_account_id" {
  value = aws_organizations_account.prod.id
}
