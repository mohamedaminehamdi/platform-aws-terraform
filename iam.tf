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

