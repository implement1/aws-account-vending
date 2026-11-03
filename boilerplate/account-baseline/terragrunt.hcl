# Generated per vended account by the account-vend workflow.
# Plan/apply runs inside the child account via OrganizationAccountAccessRole.

terraform {
  source = "../../../../terraform/account-baseline"
}

inputs = {
  aws_region         = "{{ .AwsRegion }}"
  enable_guardduty   = {{ .EnableGuardDuty }}
  enable_config      = {{ .EnableConfig }}
  tags = {{ .DefaultTags | toJson }}
}
