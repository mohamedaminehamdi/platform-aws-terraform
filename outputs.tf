################################################################################
# Outputs
################################################################################

# VPC
output "platform_vpc_id" {
  value = aws_vpc.platform.id
}

output "eks_vpc_id" {
  value = aws_vpc.eks.id
}

# EKS
output "eks_cluster_endpoint" {
  value = aws_eks_cluster.platform_kube_dev.endpoint
}

output "eks_cluster_name" {
  value = aws_eks_cluster.platform_kube_dev.name
}

# ALB DNS Names
output "frontend_alb_dns" {
  value = aws_lb.frontend.dns_name
}

output "backend_alb_dns" {
  value = aws_lb.backend.dns_name
}

# Bastion Public IP
output "bastion_public_ip" {
  value = aws_instance.bastion.public_ip
}

# NetBird VPN Public IP
output "netbird_vpn_public_ip" {
  value = aws_eip.netbird_vpn.public_ip
}
