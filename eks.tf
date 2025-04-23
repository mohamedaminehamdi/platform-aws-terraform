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

################################################################################
# EKS Route Tables
################################################################################

resource "aws_route_table" "eks_public" {
  vpc_id = aws_vpc.eks.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eks.id
  }

  tags = {
    Name        = "platform-kube-dev-public-rt"
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_route_table" "eks_private" {
  vpc_id = aws_vpc.eks.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.eks.id
  }

  tags = {
    Name        = "platform-kube-dev-private-rt"
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_route_table_association" "eks_public_2a" {
  subnet_id      = aws_subnet.eks_public_2a.id
  route_table_id = aws_route_table.eks_public.id
}

resource "aws_route_table_association" "eks_public_2b" {
  subnet_id      = aws_subnet.eks_public_2b.id
  route_table_id = aws_route_table.eks_public.id
}

resource "aws_route_table_association" "eks_private_2a" {
  subnet_id      = aws_subnet.eks_private_2a.id
  route_table_id = aws_route_table.eks_private.id
}

resource "aws_route_table_association" "eks_private_2b" {
  subnet_id      = aws_subnet.eks_private_2b.id
  route_table_id = aws_route_table.eks_private.id
}

################################################################################
# EKS Security Groups
################################################################################

resource "aws_security_group" "eks_cluster" {
  name        = "platform-kube-dev-cluster-sg"
  description = "Security group for EKS cluster control plane"
  vpc_id      = aws_vpc.eks.id

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.eks_nodes.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "platform-kube-dev-cluster-sg"
    Project     = "platform-kube"
    Environment = "development"
  }

  lifecycle {
    ignore_changes = [ingress, egress]
  }
}

resource "aws_security_group" "eks_nodes" {
  name        = "platform-kube-dev-node-sg"
  description = "Security group for EKS worker nodes"
  vpc_id      = aws_vpc.eks.id

  ingress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    self      = true
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "platform-kube-dev-node-sg"
    Project     = "platform-kube"
    Environment = "development"
  }

  lifecycle {
    ignore_changes = [ingress, egress]
  }
}

################################################################################
# EKS Cluster
################################################################################

resource "aws_eks_cluster" "platform_kube_dev" {
  name                          = "platform-kube-dev"
  role_arn                      = aws_iam_role.eks_cluster.arn
  version                       = "1.35"
  bootstrap_self_managed_addons = false

  vpc_config {
    subnet_ids = [
      aws_subnet.eks_public_2a.id,
      aws_subnet.eks_public_2b.id,
      aws_subnet.eks_private_2a.id,
      aws_subnet.eks_private_2b.id,
    ]

    security_group_ids = [aws_security_group.eks_cluster.id]

    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = ["0.0.0.0/0"]
  }

  tags = {
    Project     = "platform-kube"
    Environment = "development"
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy,
    aws_iam_role_policy_attachment.eks_vpc_resource_controller,
  ]

  lifecycle {
    ignore_changes = [version]
  }
}

################################################################################
# EKS Node Group
################################################################################

resource "aws_eks_node_group" "general" {
  cluster_name    = aws_eks_cluster.platform_kube_dev.name
  node_group_name = "general"
  node_role_arn   = aws_iam_role.eks_node_group.arn

  subnet_ids = [
    aws_subnet.eks_private_2a.id,
    aws_subnet.eks_private_2b.id,
  ]

  instance_types = ["t3.medium"]
  ami_type       = "AL2023_x86_64_STANDARD"
  capacity_type  = "ON_DEMAND"
  disk_size      = 20

  scaling_config {
    desired_size = 3
    max_size     = 5
    min_size     = 2
  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    role = "general"
  }

  tags = {
    Name        = "platform-kube-dev-general"
    Project     = "platform-kube"
    Environment = "development"
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_worker_node,
    aws_iam_role_policy_attachment.eks_cni,
    aws_iam_role_policy_attachment.eks_ecr_readonly,
    aws_iam_role_policy_attachment.eks_ssm,
  ]

  lifecycle {
    ignore_changes = [scaling_config[0].desired_size, ami_type, release_version, version]
  }
}
