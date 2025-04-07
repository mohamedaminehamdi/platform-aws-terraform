# CLAUDE.md - Platform AWS Terraform

## Project Overview

This repo manages Platform's AWS infrastructure using Terraform.
- **AWS Account**: 123456789012
- **Region**: us-west-2 (Oregon)
- **AWS Profile**: `newaccount`
- **Provider**: hashicorp/aws ~> 5.0
- **State**: Local (terraform.tfstate) - do NOT commit state files

## Architecture

Four VPCs in us-west-2:
- **platform-vpc** (10.0.0.0/16): Production workloads (bastion, frontend, backend)
- **platform-kube-dev-vpc** (10.0.0.0/16): EKS Kubernetes cluster
- **Default VPC** (172.31.0.0/16): Legacy instances (landing, infisical, netbird, tools, dify, etc.)
- **Databricks VPC** (10.94.0.0/16): Managed by Databricks - do NOT terraform

## File Organization

Follow standard Terraform conventions:
| File | Contents |
|------|----------|
| `main.tf` | Provider config, default tags |
| `variables.tf` | Input variables |
| `vpc.tf` | platform-vpc: VPC, subnets, IGW, NAT, route tables |
| `eks.tf` | platform-kube-dev: EKS cluster, node groups, VPC |
| `security-groups.tf` | Security groups (platform-vpc) |
| `default-vpc.tf` | Default VPC instances, SGs, EIPs |
| `ec2.tf` | EC2 instances (platform-vpc) |
| `alb.tf` | ALBs, target groups, listeners |
| `acm.tf` | ACM SSL certificates |
| `iam.tf` | IAM roles, policies, instance profiles |
| `s3.tf` | S3 buckets |
| `ecr.tf` | ECR repositories |
| `key-pairs.tf` | SSH key pairs |
| `secrets.tf` | Secrets Manager secrets |
| `route53.tf` | Route 53 hosted zones and DNS records |
| `outputs.tf` | Output values |

