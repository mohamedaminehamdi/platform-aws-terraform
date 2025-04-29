#!/bin/bash
# Import script for Platform AWS Terraform
# Run each command one at a time, checking for errors

set -e

echo "=== Importing Platform VPC ==="
terraform import aws_vpc.platform vpc-08f681ece6748af4b
terraform import aws_subnet.platform_public_1 subnet-0f6c85d00b7b2fa72
terraform import aws_subnet.platform_public_2 subnet-07a1c87fc8cf42d1d
terraform import aws_subnet.platform_private_1 subnet-089e148435660eedb
terraform import aws_subnet.platform_private_2 subnet-0dba7df12bb648eb5
terraform import aws_internet_gateway.platform igw-0aa1fdd4166b1b332
terraform import aws_eip.platform_nat eipalloc-08e3a7470d8e06db9
terraform import aws_nat_gateway.platform nat-09a90f8d2e4e3af46
terraform import aws_route_table.platform_public rtb-0d523e39fb7f23a15
terraform import aws_route_table.platform_private rtb-0536f5b4db6bfcde9
terraform import aws_route_table_association.platform_public_1 subnet-0f6c85d00b7b2fa72/rtb-0d523e39fb7f23a15
terraform import aws_route_table_association.platform_public_2 subnet-07a1c87fc8cf42d1d/rtb-0d523e39fb7f23a15
terraform import aws_route_table_association.platform_private_1 subnet-089e148435660eedb/rtb-0536f5b4db6bfcde9
terraform import aws_route_table_association.platform_private_2 subnet-0dba7df12bb648eb5/rtb-0536f5b4db6bfcde9

echo "=== Importing Platform VPC Security Groups ==="
terraform import aws_security_group.bastion sg-0c632cda1c538aaed
terraform import aws_security_group.frontend_alb sg-0c8aa28bf49857910
terraform import aws_security_group.backend_alb sg-026281bc58f6e9008
terraform import aws_security_group.frontend_instance sg-0ea01d8138a351913
terraform import aws_security_group.backend_instance sg-0856cb8fe1e6e4055

echo "=== Importing Platform VPC EC2 ==="
terraform import aws_instance.bastion i-0bf32c7cc574103cd
terraform import aws_instance.frontend i-0b67a38b1ae2caf4b
terraform import aws_instance.backend i-04028ee6b85a75320

echo "=== Importing ALBs ==="
terraform import aws_lb.frontend arn:aws:elasticloadbalancing:us-west-2:123456789012:loadbalancer/app/platform-frontend-alb/cbecab7f8bfab1b6
terraform import aws_lb.backend arn:aws:elasticloadbalancing:us-west-2:123456789012:loadbalancer/app/platform-backend-alb/b32c771576b3c94c
terraform import aws_lb_target_group.frontend arn:aws:elasticloadbalancing:us-west-2:123456789012:targetgroup/platform-frontend-tg/b2e92e03675fd07d
terraform import aws_lb_target_group.backend arn:aws:elasticloadbalancing:us-west-2:123456789012:targetgroup/platform-backend-tg/3fcd3e04fc4e085e
terraform import aws_lb_listener.frontend_https arn:aws:elasticloadbalancing:us-west-2:123456789012:listener/app/platform-frontend-alb/cbecab7f8bfab1b6/008fc714a14de341
terraform import aws_lb_listener.frontend_http arn:aws:elasticloadbalancing:us-west-2:123456789012:listener/app/platform-frontend-alb/cbecab7f8bfab1b6/c63cdbc7e8a73af7
terraform import aws_lb_listener.backend_https arn:aws:elasticloadbalancing:us-west-2:123456789012:listener/app/platform-backend-alb/b32c771576b3c94c/d20db5b8224ef345
terraform import aws_lb_listener.backend_http arn:aws:elasticloadbalancing:us-west-2:123456789012:listener/app/platform-backend-alb/b32c771576b3c94c/8627df797da79b60

echo "=== Importing ACM ==="
terraform import aws_acm_certificate.demo_example_com arn:aws:acm:us-west-2:123456789012:certificate/9c8969f7-ddf9-429a-8be0-2743d111192d
terraform import aws_acm_certificate.api_example_com arn:aws:acm:us-west-2:123456789012:certificate/c73fd9a7-39d6-4d62-b7df-a576fc077f31

echo "=== Importing Key Pairs ==="
terraform import aws_key_pair.webserver_access webserver-access
terraform import aws_key_pair.netbird_access NetBird-access
terraform import aws_key_pair.infisical_access infisical-access
terraform import aws_key_pair.platform_ec2_access platform-ec2-access

echo "=== Importing Default VPC Security Groups ==="
terraform import aws_security_group.netbird_vpn sg-0822f1d17bf1675a2
terraform import aws_security_group.launch_wizard_1 sg-0cc9ca5552b25c487
terraform import aws_security_group.launch_wizard_2 sg-053bce4c74c19b448
terraform import aws_security_group.launch_wizard_3 sg-054dde558ab1a9e96
terraform import aws_security_group.launch_wizard_4 sg-05497c5759a6be671
terraform import aws_security_group.launch_wizard_5 sg-025da464bcadc0788
terraform import aws_security_group.launch_wizard_6 sg-07e2ecde55933ed35
terraform import aws_security_group.launch_wizard_8 sg-0791ac22a061a407f
terraform import aws_security_group.launch_wizard_10 sg-000a1d4f2e53a555f
terraform import aws_security_group.launch_wizard_12 sg-06309f69b8e93f8b4
terraform import aws_security_group.launch_wizard_13 sg-019970242d4bc59c3
terraform import aws_security_group.launch_wizard_15 sg-0462efdcf3afd0989
terraform import aws_security_group.launch_wizard_16 sg-0c93a0ded2091bc4d

echo "=== Importing Default VPC EC2 Instances ==="
terraform import aws_instance.platform_landing i-0fb5c92293287a76a
terraform import aws_instance.infisical i-0c9c0a178a740bbc8
terraform import aws_instance.netbird_vpn i-0da0829214658db5e
terraform import aws_instance.tools i-0930f3d1da12bd11a
terraform import aws_instance.dify_aws i-013b01ed00e322c6d
terraform import aws_instance.landing_example_com i-0a340ff3bca8435dc
terraform import aws_instance.rpotential i-08bb93664246930fe
terraform import aws_instance.platform_app i-08be617e653c9277b
terraform import aws_instance.rpotential_google_fuzebox i-031bb739fbe88e93d
terraform import aws_instance.geofan i-0993c7959885842d2
terraform import aws_instance.health i-04d143ce67c381f82
terraform import aws_instance.platform_staging i-0b853138f57400577
terraform import aws_instance.luxury_travel i-0d2e4a3e4bdfd097e

echo "=== Importing EIPs ==="
terraform import aws_eip.platform_landing eipalloc-07953510c51c8ebe3
terraform import aws_eip.netbird_vpn eipalloc-0b3c511bdb1091c82
terraform import aws_eip.unattached_1 eipalloc-0ddcddec6fb09d71d
terraform import aws_eip.unattached_2 eipalloc-07cd91c803b83c18e
terraform import aws_eip.unattached_3 eipalloc-06f49a45d25d934bc
terraform import aws_eip.unattached_4 eipalloc-0c4b99cde444039ac
terraform import aws_eip.unattached_5 eipalloc-01cf4fe0766d56954

echo "=== Importing IAM ==="
terraform import aws_iam_role.platform_ec2_role platform-ec2-role
terraform import aws_iam_policy.platform_ec2_role_policy arn:aws:iam::123456789012:policy/platform-ec2-role-policy
terraform import aws_iam_role_policy_attachment.platform_ec2_role_policy platform-ec2-role/arn:aws:iam::123456789012:policy/platform-ec2-role-policy
terraform import aws_iam_instance_profile.platform_ec2_role platform-ec2-role-instance-profile

terraform import aws_iam_role.pull_ecr Pull_ECR
terraform import aws_iam_role_policy_attachment.pull_ecr 'Pull_ECR/arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly'
terraform import aws_iam_instance_profile.pull_ecr Pull_ECR

terraform import aws_iam_role.read_write_secrets Read_Write_Secrets
terraform import aws_iam_role_policy_attachment.read_write_secrets 'Read_Write_Secrets/arn:aws:iam::aws:policy/SecretsManagerReadWrite'
terraform import aws_iam_instance_profile.read_write_secrets Read_Write_Secrets

echo "=== Importing EKS VPC ==="
terraform import aws_vpc.eks vpc-007c411d3b62b54cf
terraform import aws_subnet.eks_public_2a subnet-0661d764342b9041b
terraform import aws_subnet.eks_public_2b subnet-09dbe2d3e404296f6
terraform import aws_subnet.eks_private_2a subnet-05167bf899ee1ce37
terraform import aws_subnet.eks_private_2b subnet-077a4ab63bd09cd8c
terraform import aws_internet_gateway.eks igw-08fca47b085a372df
terraform import aws_eip.eks_nat eipalloc-0e2d9956254b061f7
terraform import aws_nat_gateway.eks nat-0ce5a8f99c628e838
terraform import aws_route_table.eks_public rtb-0e7b97fea58709574
terraform import aws_route_table.eks_private rtb-0d02bdfb2f2671efd
terraform import aws_route_table_association.eks_public_2a subnet-0661d764342b9041b/rtb-0e7b97fea58709574
terraform import aws_route_table_association.eks_public_2b subnet-09dbe2d3e404296f6/rtb-0e7b97fea58709574
terraform import aws_route_table_association.eks_private_2a subnet-05167bf899ee1ce37/rtb-0d02bdfb2f2671efd
terraform import aws_route_table_association.eks_private_2b subnet-077a4ab63bd09cd8c/rtb-0d02bdfb2f2671efd

echo "=== Importing EKS Security Groups ==="
terraform import aws_security_group.eks_cluster sg-0e04247c1d54d9a42
terraform import aws_security_group.eks_nodes sg-0aed2ecd4de158669

echo "=== Importing EKS Cluster ==="
terraform import aws_eks_cluster.platform_kube_dev platform-kube-dev
terraform import aws_eks_node_group.general platform-kube-dev:general

echo "=== Importing EKS IAM ==="
terraform import aws_iam_role.eks_cluster platform-kube-dev-cluster-role
terraform import aws_iam_role_policy_attachment.eks_cluster_policy 'platform-kube-dev-cluster-role/arn:aws:iam::aws:policy/AmazonEKSClusterPolicy'
terraform import aws_iam_role_policy_attachment.eks_vpc_resource_controller 'platform-kube-dev-cluster-role/arn:aws:iam::aws:policy/AmazonEKSVPCResourceController'

terraform import aws_iam_role.eks_node_group platform-kube-dev-node-group-role
terraform import aws_iam_role_policy_attachment.eks_worker_node 'platform-kube-dev-node-group-role/arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy'
terraform import aws_iam_role_policy_attachment.eks_cni 'platform-kube-dev-node-group-role/arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy'
terraform import aws_iam_role_policy_attachment.eks_ecr_readonly 'platform-kube-dev-node-group-role/arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly'
terraform import aws_iam_role_policy_attachment.eks_ssm 'platform-kube-dev-node-group-role/arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore'

echo "=== Importing OIDC Provider ==="
terraform import aws_iam_openid_connect_provider.eks arn:aws:iam::123456789012:oidc-provider/oidc.eks.us-west-2.amazonaws.com/id/0EDBF93F3F51DC419BC1DA30342A46F9

echo "=== Importing CSI Roles ==="
terraform import 'aws_iam_role.csi["dev-backend"]' platform-kube-dev-backend-csi-role
terraform import 'aws_iam_role.csi["dev-frontend"]' platform-kube-dev-frontend-csi-role
terraform import 'aws_iam_role.csi["staging-backend"]' platform-kube-staging-backend-csi-role
terraform import 'aws_iam_role.csi["staging-frontend"]' platform-kube-staging-frontend-csi-role
terraform import 'aws_iam_role.csi["prod-backend"]' platform-kube-prod-backend-csi-role
terraform import 'aws_iam_role.csi["prod-frontend"]' platform-kube-prod-frontend-csi-role

terraform import 'aws_iam_policy.csi["dev-backend"]' arn:aws:iam::123456789012:policy/platform-kube-dev-backend-csi-secrets-manager-policy
terraform import 'aws_iam_policy.csi["dev-frontend"]' arn:aws:iam::123456789012:policy/platform-kube-dev-frontend-csi-secrets-manager-policy
terraform import 'aws_iam_policy.csi["staging-backend"]' arn:aws:iam::123456789012:policy/platform-kube-staging-backend-csi-secrets-manager-policy
terraform import 'aws_iam_policy.csi["staging-frontend"]' arn:aws:iam::123456789012:policy/platform-kube-staging-frontend-csi-secrets-manager-policy
terraform import 'aws_iam_policy.csi["prod-backend"]' arn:aws:iam::123456789012:policy/platform-kube-prod-backend-csi-secrets-manager-policy
terraform import 'aws_iam_policy.csi["prod-frontend"]' arn:aws:iam::123456789012:policy/platform-kube-prod-frontend-csi-secrets-manager-policy

terraform import 'aws_iam_role_policy_attachment.csi["dev-backend"]' platform-kube-dev-backend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-dev-backend-csi-secrets-manager-policy
terraform import 'aws_iam_role_policy_attachment.csi["dev-frontend"]' platform-kube-dev-frontend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-dev-frontend-csi-secrets-manager-policy
terraform import 'aws_iam_role_policy_attachment.csi["staging-backend"]' platform-kube-staging-backend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-staging-backend-csi-secrets-manager-policy
terraform import 'aws_iam_role_policy_attachment.csi["staging-frontend"]' platform-kube-staging-frontend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-staging-frontend-csi-secrets-manager-policy
terraform import 'aws_iam_role_policy_attachment.csi["prod-backend"]' platform-kube-prod-backend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-prod-backend-csi-secrets-manager-policy
terraform import 'aws_iam_role_policy_attachment.csi["prod-frontend"]' platform-kube-prod-frontend-csi-role/arn:aws:iam::123456789012:policy/platform-kube-prod-frontend-csi-secrets-manager-policy

echo "=== Importing cert-manager and external-dns roles ==="
terraform import aws_iam_role.cert_manager platform-kube-dev-cert-manager-role
terraform import aws_iam_policy.cert_manager arn:aws:iam::123456789012:policy/platform-kube-dev-cert-manager-route53
terraform import aws_iam_role_policy_attachment.cert_manager platform-kube-dev-cert-manager-role/arn:aws:iam::123456789012:policy/platform-kube-dev-cert-manager-route53

terraform import aws_iam_role.external_dns platform-kube-dev-external-dns-role
terraform import aws_iam_policy.external_dns arn:aws:iam::123456789012:policy/platform-kube-dev-external-dns-policy
terraform import aws_iam_role_policy_attachment.external_dns platform-kube-dev-external-dns-role/arn:aws:iam::123456789012:policy/platform-kube-dev-external-dns-policy

echo "=== Importing S3 Buckets ==="
terraform import aws_s3_bucket.platform_assets platform-assets-bucket
terraform import aws_s3_bucket.platform_kube_terraform_state platform-kube-terraform-state
terraform import aws_s3_bucket_versioning.platform_kube_terraform_state platform-kube-terraform-state
terraform import aws_s3_bucket_public_access_block.platform_kube_terraform_state platform-kube-terraform-state
terraform import aws_s3_bucket.platform_mock_data platform-mock-data
terraform import aws_s3_bucket_public_access_block.platform_mock_data platform-mock-data
terraform import aws_s3_bucket.lovable_deployer_terraform_state lovable-deployer-terraform-state
terraform import aws_s3_bucket_versioning.lovable_deployer_terraform_state lovable-deployer-terraform-state
terraform import aws_s3_bucket_public_access_block.lovable_deployer_terraform_state lovable-deployer-terraform-state
terraform import aws_s3_bucket.portfolio_example_com portfolio.example.com
terraform import aws_s3_bucket.platform_app platform-app
terraform import aws_s3_bucket.vipplay_mock_data vipplay-mock-data
terraform import aws_s3_bucket_public_access_block.vipplay_mock_data vipplay-mock-data
terraform import aws_s3_bucket.axesai_data axesai-data
terraform import aws_s3_bucket_public_access_block.axesai_data axesai-data

echo "=== Importing ECR Repositories ==="
terraform import aws_ecr_repository.platform_landing dev/platform-landing
terraform import aws_ecr_repository.platform_frontend platform-frontend
terraform import aws_ecr_repository.platform_backend platform-backend
terraform import aws_ecr_repository.portfolio_platform_app portfolio-platform-app
terraform import aws_ecr_repository.energy_frontend energy-frontend
terraform import aws_ecr_repository.energy_backend energy-backend
terraform import aws_ecr_repository.platform_app_frontend platform-app-frontend
terraform import aws_ecr_repository.platform_app_backend platform-app-backend
terraform import aws_ecr_repository.health_frontend health-frontend
terraform import aws_ecr_repository.health_backend health-backend
terraform import aws_ecr_repository.luxury_travel_frontend luxury-travel-frontend
terraform import aws_ecr_repository.luxury_travel_backend luxury-travel-backend
terraform import aws_ecr_repository.landing_platform_app landing-platform-app
terraform import aws_ecr_repository.rpotential_google_fuzebox_fontend rpotential-google-fuzebox-fontend
terraform import aws_ecr_repository.geo_zone_frontend geo-zone-frontend
terraform import aws_ecr_repository.geo_zone_backend geo-zone-backend

echo "=== Importing Secrets Manager ==="
terraform import aws_secretsmanager_secret.platform_staging_backend arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-staging-backend-Oox4dQ
terraform import aws_secretsmanager_secret.platform_staging_frontend arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-staging-frontend-YtnIMG
terraform import aws_secretsmanager_secret.platform_prod_backend arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-prod-backend-nYM0Of
terraform import aws_secretsmanager_secret.platform_prod_frontend arn:aws:secretsmanager:us-west-2:123456789012:secret:platform-prod-frontend-Eiz2bF

echo "=== Importing Route53 ==="
terraform import aws_route53_zone.example_com Z0123456789EXAMPLE01
terraform import aws_route53_zone.vegasnightpulse Z0123456789EXAMPLE02

echo "=== Done! Run 'terraform plan' to verify ==="
