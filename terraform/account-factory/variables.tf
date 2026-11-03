variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "account_requests" {
  description = "Map of account_name => request parsed from accounts/_requests/*.yml"
  type = map(object({
    account_name        = string
    account_email       = string
    organizational_unit = string
    aws_region          = string
    account_family      = string
    tags                = map(string)
    create_vpc          = bool
    enable_cloudtrail   = bool
    enable_guardduty    = bool
    enable_config       = bool
    remove_default_vpc  = bool
    iam_password_policy = string
  }))
}
