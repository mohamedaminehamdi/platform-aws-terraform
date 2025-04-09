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

## Critical Rules

### Safety First
- NEVER run `terraform apply` without showing the plan to the user first
- NEVER run `terraform destroy` unless explicitly asked
- ALWAYS check for "destroy" or "replace" in plan output before proceeding
- ALWAYS use `lifecycle { ignore_changes }` for attributes managed outside Terraform (AMIs, user_data, launch_templates)
- ALWAYS use `--profile newaccount` when running AWS CLI commands for this account

### State Management
- State is local - never commit `*.tfstate` or `*.tfstate.backup`
- Never commit `*.tfvars` files (contain sensitive values)
- When importing existing resources, always run `terraform plan` after import to verify no destructive changes

### Security Groups
- Use **inline** `ingress`/`egress` blocks inside `aws_security_group` resources
- Do NOT use separate `aws_security_group_rule` resources (they can't be imported and cause duplicate rule errors)
- For circular SG references, use `lifecycle { ignore_changes = [ingress, egress] }` on one side

### EC2 Instances
- All instances use `lifecycle { ignore_changes = [ami, user_data, user_data_base64, launch_template] }`
- This prevents Terraform from replacing running instances when AMIs or user_data change
- Netbird VPN instance needs `source_dest_check = false`

### Key Pairs
- Key pairs use `lifecycle { ignore_changes = [public_key] }` because AWS doesn't expose public keys for import

### EKS Cluster
- The EKS cluster (platform-kube-dev) has its own VPC, subnets, and security groups
- Node groups are managed by EKS - be careful with lifecycle ignore_changes
- CSI driver roles exist for secrets management in pods

### Naming Conventions
- Resource names: `snake_case` (e.g., `aws_instance.bastion`)
- AWS resource names: Match existing names in AWS
- Tags: Always include `Name` tag matching the AWS console name

## Not Managed (By Design)

- **Databricks VPC** and all Databricks resources (managed by Databricks)
- **Databricks IAM roles** (prefixed with `databricks-workspace-stack-`)
- **Databricks Lambda functions**
- **Databricks S3 buckets** (prefixed with `databricks-workspace-stack-`)

## Coding Standards

### Terraform Style
- Run `terraform fmt` before committing
- Run `terraform validate` to check syntax
- Use variables for values shared across resources
- Use `data` sources for resources not managed by this config
- Group related resources with comment headers

### Adding New Resources
1. Write the Terraform resource definition
2. If the resource already exists in AWS, import it: `terraform import <address> <id>`
3. Run `terraform plan` to verify no destructive changes
4. Show the plan to the user before applying
5. Only apply after user confirmation

### Modifying Existing Resources
1. Read the current `.tf` file first
2. Check if the change could force resource replacement
3. If replacement risk exists, add to `lifecycle { ignore_changes }` or match the existing AWS value
4. Run `terraform plan` and verify 0 destroys

## Common Commands

```bash
terraform init                    # Initialize
terraform fmt                     # Format .tf files
terraform validate                # Check syntax
terraform plan                    # Preview changes
terraform apply                   # Apply (requires user confirmation)
terraform state list              # List managed resources
terraform import <addr> <id>      # Import existing resource

# AWS CLI (always use profile)
aws <command> --profile newaccount
```

## DNS Zones

- **example.com** - Main application domain
- **vegasnightpulse.com** - Additional domain

## Key Infrastructure

- 5 unattached EIPs - review if these can be released to save costs
- 4 stopped instances (geofan, health, platform-staging, luxury-travel) - review if needed

## Import Gotchas (Lessons Learned)

These are common dead ends encountered during terraform import. Keep them in mind:

### Security Group Names & Descriptions
- **SG names in AWS may differ from what you expect** - always check the actual AWS name before writing TF (e.g., `backend-alb-sg` not `platform-backend-alb-sg`)
- **SG description changes force replacement** - descriptions are immutable in AWS. Always match the exact description from AWS, or use `lifecycle { ignore_changes = [description] }` for launch-wizard SGs

### EKS Cluster
- **`bootstrap_self_managed_addons`** defaults to `true` in Terraform but is `false` in existing clusters - this forces replacement. Always set it explicitly to match the existing cluster
- **EKS-managed SG** (`eks-cluster-sg-*`) is auto-created by EKS - use `lifecycle { ignore_changes = [ingress, egress] }` on custom SGs
- **EKS node group** scaling - use `lifecycle { ignore_changes = [scaling_config[0].desired_size] }` since autoscaler changes this
- **EKS version** - use `lifecycle { ignore_changes = [version] }` to prevent unintended upgrades

### IAM Policies
- **Policy name changes force replacement** - if using `for_each`, ensure the generated name exactly matches the existing AWS policy name
- **Policy description changes force replacement** - always include the existing description from AWS
- **Key pairs import by name**, not by ID - e.g., `terraform import aws_key_pair.foo key-name` not `key-id`

### Route53
- **ACM validation CNAME names** are auto-generated and unique - get actual values from `aws route53 list-resource-record-sets` before writing TF
- **Import format**: `ZONEID_recordname_type` (e.g., `Z123_www.example.com_A`)
- **Target group attachments** cannot be imported - they must be created (safe to apply, just registers existing instances)

### S3 Buckets
- **Cannot import cross-region buckets** - if a bucket is in us-east-1 and your provider is us-west-2, skip it

### VPC
- **`enable_dns_hostnames`** may be false in existing VPCs even though you'd expect it to be true - always check
