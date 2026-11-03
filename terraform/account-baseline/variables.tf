variable "aws_region" {
  type = string
}
variable "enable_guardduty" {
  type    = bool
  default = true
}
variable "enable_config" {
  type    = bool
  default = true
}
variable "enable_cloudtrail" {
  type    = bool
  default = true
}
variable "remove_default_vpc" {
  type    = bool
  default = true
}
variable "iam_password_policy" {
  type    = string
  default = "strict"
}
variable "tags" {
  type    = map(string)
  default = {}
}
