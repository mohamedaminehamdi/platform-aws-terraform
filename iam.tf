################################################################################
# IAM Policy - platform-least (not currently attached to any entity)
################################################################################

resource "aws_iam_policy" "platform_least" {
  name        = "platform-least"
  description = ""

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      { Sid = "S3FullAccess", Effect = "Allow", Action = ["s3:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      { Sid = "EC2FullAccess", Effect = "Allow", Action = ["ec2:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      { Sid = "IAMPassRoleRestricted", Effect = "Allow", Action = ["iam:PassRole"], Resource = "*", Condition = { StringEquals = { "iam:PassedToService" = ["ec2.amazonaws.com", "autoscaling.amazonaws.com", "elasticloadbalancing.amazonaws.com", "rds.amazonaws.com"] } } },
      {
        Sid    = "IAMManagement"
        Effect = "Allow"
        Action = [
          "iam:GetRole", "iam:CreateRole", "iam:DeleteRole", "iam:UpdateRole",
          "iam:AttachRolePolicy", "iam:DetachRolePolicy", "iam:PutRolePolicy", "iam:DeleteRolePolicy",
          "iam:GetRolePolicy", "iam:ListRolePolicies", "iam:ListAttachedRolePolicies",
          "iam:ListInstanceProfilesForRole", "iam:CreateInstanceProfile", "iam:DeleteInstanceProfile",
          "iam:GetInstanceProfile", "iam:ListInstanceProfiles", "iam:AddRoleToInstanceProfile",
          "iam:RemoveRoleFromInstanceProfile", "iam:TagRole", "iam:UntagRole", "iam:ListRoleTags",
          "iam:CreateUser", "iam:DeleteUser", "iam:GetUser", "iam:ListUsers",
          "iam:CreateAccessKey", "iam:DeleteAccessKey", "iam:GetAccessKeyLastUsed",
          "iam:ListAccessKeys", "iam:UpdateAccessKey",
          "iam:CreatePolicy", "iam:DeletePolicy", "iam:GetPolicy", "iam:GetPolicyVersion",
          "iam:ListPolicies", "iam:ListPolicyVersions",
          "iam:AttachUserPolicy", "iam:DetachUserPolicy", "iam:ListAttachedUserPolicies",
          "iam:ListUserPolicies", "iam:PutUserPolicy", "iam:DeleteUserPolicy", "iam:GetUserPolicy",
          "iam:TagUser", "iam:UntagUser", "iam:ListUserTags",
          "iam:TagPolicy", "iam:UntagPolicy", "iam:ListPolicyTags"
        ]
        Resource = "*"
      },
      { Sid = "ELBFullAccess", Effect = "Allow", Action = ["elasticloadbalancing:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      { Sid = "AutoScalingFullAccess", Effect = "Allow", Action = ["autoscaling:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      { Sid = "DocumentDBFullAccess", Effect = "Allow", Action = ["rds:*", "rds-db:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      {
        Sid    = "ECRAccess"
        Effect = "Allow"
        Action = [
          "ecr:GetAuthorizationToken", "ecr:BatchCheckLayerAvailability", "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage", "ecr:CreateRepository", "ecr:DeleteRepository", "ecr:DescribeRepositories",
          "ecr:ListImages", "ecr:DescribeImages", "ecr:PutImage", "ecr:BatchDeleteImage",
          "ecr:GetRepositoryPolicy", "ecr:SetRepositoryPolicy", "ecr:DeleteRepositoryPolicy",
          "ecr:TagResource", "ecr:UntagResource", "ecr:ListTagsForResource"
        ]
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } }
      },
      {
        Sid    = "SecretsManagerAccess"
        Effect = "Allow"
        Action = [
          "secretsmanager:CreateSecret", "secretsmanager:DeleteSecret", "secretsmanager:DescribeSecret",
          "secretsmanager:GetSecretValue", "secretsmanager:PutSecretValue", "secretsmanager:UpdateSecret",
          "secretsmanager:RestoreSecret", "secretsmanager:TagResource", "secretsmanager:UntagResource",
          "secretsmanager:ListSecrets", "secretsmanager:ListSecretVersionIds",
          "secretsmanager:GetResourcePolicy", "secretsmanager:PutResourcePolicy", "secretsmanager:DeleteResourcePolicy"
        ]
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } }
      },
      {
        Sid    = "KMSAccess"
        Effect = "Allow"
        Action = [
          "kms:Decrypt", "kms:DescribeKey", "kms:Encrypt", "kms:GenerateDataKey",
          "kms:GenerateDataKeyWithoutPlaintext", "kms:ReEncryptFrom", "kms:ReEncryptTo",
          "kms:CreateGrant", "kms:RetireGrant", "kms:ListGrants", "kms:ListKeys", "kms:ListAliases"
        ]
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } }
      },
      {
        Sid    = "SSMAccess"
        Effect = "Allow"
        Action = [
          "ssm:GetParameter", "ssm:GetParameters", "ssm:GetParametersByPath",
          "ssm:PutParameter", "ssm:DeleteParameter", "ssm:DescribeParameters",
          "ssm:AddTagsToResource", "ssm:RemoveTagsFromResource", "ssm:ListTagsForResource"
        ]
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } }
      },
      {
        Sid    = "CloudWatchLogsAccess"
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup", "logs:CreateLogStream", "logs:DeleteLogGroup", "logs:DeleteLogStream",
          "logs:DescribeLogGroups", "logs:DescribeLogStreams", "logs:PutLogEvents", "logs:GetLogEvents",
          "logs:FilterLogEvents", "logs:PutRetentionPolicy", "logs:DeleteRetentionPolicy",
          "logs:TagLogGroup", "logs:UntagLogGroup", "logs:ListTagsLogGroup"
        ]
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } }
      },
      { Sid = "StsAccess", Effect = "Allow", Action = ["sts:GetCallerIdentity", "sts:AssumeRole", "sts:TagSession"], Resource = "*" },
      { Sid = "CertificateManagerFullAccess", Effect = "Allow", Action = ["acm:*"], Resource = "*", Condition = { StringEquals = { "aws:RequestedRegion" = "us-west-2" } } },
      { Sid = "Route53FullAccess", Effect = "Allow", Action = ["route53:*"], Resource = "*" }
    ]
  })
}

################################################################################
# IAM Roles - EC2
################################################################################

################################################################################
# platform-ec2-role (frontend & backend instances)
################################################################################

resource "aws_iam_role" "platform_ec2_role" {
  name = "platform-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "platform_ec2_role_policy" {
  name = "platform-ec2-role-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["secretsmanager:GetSecretValue"]
        Effect   = "Allow"
        Resource = "arn:aws:secretsmanager:us-west-2:123456789012:secret:*"
      },
      {
        Action = [
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "platform_ec2_role_policy" {
  role       = aws_iam_role.platform_ec2_role.name
  policy_arn = aws_iam_policy.platform_ec2_role_policy.arn
}

resource "aws_iam_instance_profile" "platform_ec2_role" {
  name = "platform-ec2-role-instance-profile"
  role = aws_iam_role.platform_ec2_role.name
}

################################################################################
# Pull_ECR role (landing, stopped instances)
################################################################################

resource "aws_iam_role" "pull_ecr" {
  name        = "Pull_ECR"
  description = "Allows EC2 instances to call AWS services on your behalf."

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "pull_ecr" {
  role       = aws_iam_role.pull_ecr.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource "aws_iam_instance_profile" "pull_ecr" {
  name = "Pull_ECR"
  role = aws_iam_role.pull_ecr.name
}

################################################################################
# Read_Write_Secrets role
################################################################################

resource "aws_iam_role" "read_write_secrets" {
  name        = "Read_Write_Secrets"
  description = "Allows EC2 instances to call AWS services on your behalf."

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "read_write_secrets" {
  role       = aws_iam_role.read_write_secrets.name
  policy_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"
}

resource "aws_iam_instance_profile" "read_write_secrets" {
  name = "Read_Write_Secrets"
  role = aws_iam_role.read_write_secrets.name
}

################################################################################
# IAM Roles - EKS Cluster
################################################################################

resource "aws_iam_role" "eks_cluster" {
  name = "platform-kube-dev-cluster-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  role       = aws_iam_role.eks_cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

resource "aws_iam_role_policy_attachment" "eks_vpc_resource_controller" {
  role       = aws_iam_role.eks_cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController"
}

################################################################################
# IAM Roles - EKS Node Group
################################################################################

resource "aws_iam_role" "eks_node_group" {
  name = "platform-kube-dev-node-group-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

