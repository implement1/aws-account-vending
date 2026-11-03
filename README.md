# aws-account-vending

PR-driven AWS account vending — open a YAML PR, merge it, get a vended +
baselined AWS account. An open-source reimplementation of the Gruntwork
Landing Zone / Pipelines account-request flow.

## How it works

1. **Request** — `accounts/_requests/<name>.yml` declares the account
   (name, email, OU, region, tags, baseline toggles).
2. **Vend** — merge → `account-vend.yml` runs `terraform apply` on
   `terraform/account-factory` (`aws_organizations_account`) using OIDC —
   no stored AWS creds.
3. **Baseline PR** — workflow renders `boilerplate/account-baseline` into
   `accounts/<name>/_global/account-baseline/` and opens a follow-up PR.
4. **Apply baseline** — merge that PR → `account-baseline.yml` assumes
   `OrganizationAccountAccessRole` (auto-created in member accounts) and
   applies CloudTrail, GuardDuty, Config, EBS-default-encryption, and a
   strict IAM password policy inside the child account.

## Prereqs

- Management account inside an AWS Organization
- GitHub repo variable `ACCOUNT_VENDING_ROLE_ARN` — an IAM role in the mgmt
  account trusting GitHub OIDC, permitted `organizations:*` + `sts:AssumeRole`
- `yq`, `terraform >= 1.5`, `boilerplate` (gruntwork-io/boilerplate)

## Status

Scaffolded from the real Gruntwork pipelines actions. The YAML-request
→ apply → generated-baseline-PR flow mirrors
`pipelines-provision-account-action`.
