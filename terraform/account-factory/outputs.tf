output "vended_account_ids" {
  value = { for k, a in aws_organizations_account.account : k => a.id }
}

output "vended_account_arns" {
  value = { for k, a in aws_organizations_account.account : k => a.arn }
}
