################################################################################
# EKS VPC - platform-kube-dev
################################################################################

resource "aws_vpc" "eks" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name                                      = "platform-kube-dev-vpc"
    Project                                   = "platform-kube"
    Environment                               = "development"
    "kubernetes.io/cluster/platform-kube-dev" = "shared"
  }
}

################################################################################
# EKS Public Subnets
################################################################################

resource "aws_subnet" "eks_public_2a" {
  vpc_id                  = aws_vpc.eks.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name                                      = "platform-kube-dev-public-us-west-2a"
    "kubernetes.io/role/elb"                  = "1"
    "kubernetes.io/cluster/platform-kube-dev" = "shared"
    Project                                   = "platform-kube"
    Environment                               = "development"
  }
}

resource "aws_subnet" "eks_public_2b" {
  vpc_id                  = aws_vpc.eks.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-west-2b"
  map_public_ip_on_launch = true

  tags = {
    Name                                      = "platform-kube-dev-public-us-west-2b"
    "kubernetes.io/role/elb"                  = "1"
    "kubernetes.io/cluster/platform-kube-dev" = "shared"
    Project                                   = "platform-kube"
    Environment                               = "development"
  }
}

################################################################################
# EKS Private Subnets
################################################################################

resource "aws_subnet" "eks_private_2a" {
  vpc_id            = aws_vpc.eks.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "us-west-2a"

  tags = {
    Name                                      = "platform-kube-dev-private-us-west-2a"
    "kubernetes.io/role/internal-elb"         = "1"
    "kubernetes.io/cluster/platform-kube-dev" = "shared"
    Project                                   = "platform-kube"
    Environment                               = "development"
  }
}

resource "aws_subnet" "eks_private_2b" {
  vpc_id            = aws_vpc.eks.id
  cidr_block        = "10.0.12.0/24"
  availability_zone = "us-west-2b"

  tags = {
    Name                                      = "platform-kube-dev-private-us-west-2b"
    "kubernetes.io/role/internal-elb"         = "1"
    "kubernetes.io/cluster/platform-kube-dev" = "shared"
    Project                                   = "platform-kube"
    Environment                               = "development"
  }
}

################################################################################
# EKS Internet Gateway
################################################################################

resource "aws_internet_gateway" "eks" {
  vpc_id = aws_vpc.eks.id

  tags = {
    Name        = "platform-kube-dev-igw"
    Project     = "platform-kube"
    Environment = "development"
  }
}

################################################################################
# EKS NAT Gateway
################################################################################

resource "aws_eip" "eks_nat" {
  domain = "vpc"

  tags = {
    Name        = "platform-kube-dev-nat-eip"
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_nat_gateway" "eks" {
  allocation_id = aws_eip.eks_nat.id
  subnet_id     = aws_subnet.eks_public_2a.id

  tags = {
    Name        = "platform-kube-dev-nat"
    Project     = "platform-kube"
    Environment = "development"
  }

  depends_on = [aws_internet_gateway.eks]
}

