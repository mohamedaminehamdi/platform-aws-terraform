################################################################################
# Platform VPC
################################################################################

resource "aws_vpc" "platform" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = false

  tags = {
    Name = "platform-vpc"
  }
}

################################################################################
# Public Subnets
################################################################################

resource "aws_subnet" "platform_public_1" {
  vpc_id                  = aws_vpc.platform.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "platform-public-subnet-1"
  }
}

resource "aws_subnet" "platform_public_2" {
  vpc_id                  = aws_vpc.platform.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-west-2c"
  map_public_ip_on_launch = true

