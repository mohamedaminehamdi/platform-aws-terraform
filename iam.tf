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

  tags = {
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_iam_role_policy_attachment" "eks_worker_node" {
  role       = aws_iam_role.eks_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

resource "aws_iam_role_policy_attachment" "eks_cni" {
  role       = aws_iam_role.eks_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource "aws_iam_role_policy_attachment" "eks_ecr_readonly" {
  role       = aws_iam_role.eks_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource "aws_iam_role_policy_attachment" "eks_ssm" {
  role       = aws_iam_role.eks_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

################################################################################
# IAM - OIDC Provider for EKS
################################################################################

data "aws_eks_cluster" "platform_kube_dev" {
  name = aws_eks_cluster.platform_kube_dev.name
}

resource "aws_iam_openid_connect_provider" "eks" {
  url = data.aws_eks_cluster.platform_kube_dev.identity[0].oidc[0].issuer

  client_id_list = ["sts.amazonaws.com"]

  thumbprint_list = ["9e99a48a9960b14926bb7f3b02e22da2b0ab7280"]
}

################################################################################
# IAM - EKS CSI Roles (Secrets Manager access for pods)
################################################################################

locals {
  oidc_provider_arn = aws_iam_openid_connect_provider.eks.arn
  oidc_provider_url = replace(aws_iam_openid_connect_provider.eks.url, "https://", "")

  csi_roles = {
    "dev-backend" = {
      name        = "platform-kube-dev-backend-csi-role"
      policy_name = "platform-kube-dev-backend-csi-secrets-manager-policy"
      policy_desc = "Allow backend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-dev"
      sa          = "platform-backend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-dev-backend*"
    }
    "dev-frontend" = {
      name        = "platform-kube-dev-frontend-csi-role"
      policy_name = "platform-kube-dev-frontend-csi-secrets-manager-policy"
      policy_desc = "Allow frontend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-dev"
      sa          = "platform-frontend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-dev-frontend*"
    }
    "staging-backend" = {
      name        = "platform-kube-staging-backend-csi-role"
      policy_name = "platform-kube-staging-backend-csi-secrets-manager-policy"
      policy_desc = "Allow staging backend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-staging"
      sa          = "platform-backend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-staging-backend*"
    }
    "staging-frontend" = {
      name        = "platform-kube-staging-frontend-csi-role"
      policy_name = "platform-kube-staging-frontend-csi-secrets-manager-policy"
      policy_desc = "Allow staging frontend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-staging"
      sa          = "platform-frontend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-staging-frontend*"
    }
    "prod-backend" = {
      name        = "platform-kube-prod-backend-csi-role"
      policy_name = "platform-kube-prod-backend-csi-secrets-manager-policy"
      policy_desc = "Allow production backend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-prod"
      sa          = "platform-backend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-prod-backend*"
    }
    "prod-frontend" = {
      name        = "platform-kube-prod-frontend-csi-role"
      policy_name = "platform-kube-prod-frontend-csi-secrets-manager-policy"
      policy_desc = "Allow production frontend CSI driver to access AWS Secrets Manager"
      namespace   = "platform-prod"
      sa          = "platform-frontend-sa"
      secret_arn  = "arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-prod-frontend*"
    }
  }
}

resource "aws_iam_role" "csi" {
  for_each = local.csi_roles

  name = each.value.name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = local.oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.oidc_provider_url}:aud" = "sts.amazonaws.com"
            "${local.oidc_provider_url}:sub" = "system:serviceaccount:${each.value.namespace}:${each.value.sa}"
          }
        }
      }
    ]
  })

  tags = {
    Project     = "platform-kube"
    Environment = split("-", each.key)[0]
  }
}

resource "aws_iam_policy" "csi" {
  for_each = local.csi_roles

  name        = each.value.policy_name
  description = each.value.policy_desc

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["secretsmanager:GetSecretValue", "secretsmanager:DescribeSecret"]
        Effect   = "Allow"
        Resource = each.value.secret_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "csi" {
  for_each = local.csi_roles

  role       = aws_iam_role.csi[each.key].name
  policy_arn = aws_iam_policy.csi[each.key].arn
}

################################################################################
# IAM - EKS cert-manager Role
################################################################################

resource "aws_iam_role" "cert_manager" {
  name = "platform-kube-dev-cert-manager-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = local.oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.oidc_provider_url}:aud" = "sts.amazonaws.com"
            "${local.oidc_provider_url}:sub" = "system:serviceaccount:cert-manager:cert-manager"
          }
        }
      }
    ]
  })

  tags = {
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_iam_policy" "cert_manager" {
  name        = "platform-kube-dev-cert-manager-route53"
  description = "IAM policy for cert-manager to manage Route 53 records for DNS-01 challenge"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["route53:GetChange"]
        Effect   = "Allow"
        Resource = "arn:aws:route53:::change/*"
      },
      {
        Action   = ["route53:ChangeResourceRecordSets", "route53:ListResourceRecordSets"]
        Effect   = "Allow"
        Resource = "arn:aws:route53:::hostedzone/*"
      },
      {
        Action   = ["route53:ListHostedZonesByName", "route53:ListHostedZones"]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "cert_manager" {
  role       = aws_iam_role.cert_manager.name
  policy_arn = aws_iam_policy.cert_manager.arn
}

################################################################################
# IAM - EKS external-dns Role
################################################################################

resource "aws_iam_role" "external_dns" {
  name = "platform-kube-dev-external-dns-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = local.oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.oidc_provider_url}:aud" = "sts.amazonaws.com"
            "${local.oidc_provider_url}:sub" = "system:serviceaccount:external-dns:external-dns"
          }
        }
      }
    ]
  })

  tags = {
    Project     = "platform-kube"
    Environment = "development"
  }
}

resource "aws_iam_policy" "external_dns" {
  name        = "platform-kube-dev-external-dns-policy"
  description = "IAM policy for ExternalDNS to manage Route 53 records"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["route53:ChangeResourceRecordSets"]
        Effect   = "Allow"
        Resource = ["arn:aws:route53:::hostedzone/${aws_route53_zone.example_com.zone_id}"]
      },
      {
        Action   = ["route53:ListHostedZones", "route53:ListResourceRecordSets", "route53:ListTagsForResource"]
        Effect   = "Allow"
        Resource = ["*"]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "external_dns" {
  role       = aws_iam_role.external_dns.name
  policy_arn = aws_iam_policy.external_dns.arn
}
