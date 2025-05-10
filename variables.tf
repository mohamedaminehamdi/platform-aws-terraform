################################################################################
# General Variables
################################################################################

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
  default     = "newaccount"
}

################################################################################
# VPN CIDRs - Used across security groups
################################################################################

variable "vpn_cidrs" {
  description = "VPN/trusted IP addresses for security group rules"
  type        = list(string)
  default = [
    "203.0.113.12/32", # NetBird VPN public IP
  ]
}
