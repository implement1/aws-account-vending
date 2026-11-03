terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_organizations_organization" "org" {}

data "aws_organizations_organizational_units" "root" {
  parent_id = data.aws_organizations_organization.org.roots[0].id
}

locals {
  ou_map = { for ou in data.aws_organizations_organizational_units.root.children : ou.name => ou.id }
}

# The account itself — one per request file, keyed by account_name
resource "aws_organizations_account" "account" {
  for_each = var.account_requests

  name                       = each.value.account_name
  email                      = each.value.account_email
  iam_user_access_to_billing = "DENY"
  role_name                  = "OrganizationAccountAccessRole"
  parent_id                  = lookup(local.ou_map, each.value.organizational_unit, null)
  tags                       = each.value.tags
}
