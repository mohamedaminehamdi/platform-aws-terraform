################################################################################
# ECR Repositories
################################################################################

resource "aws_ecr_repository" "platform_landing" {
  name                 = "dev/platform-landing"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "platform_frontend" {
  name                 = "platform-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "platform_backend" {
  name                 = "platform-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "portfolio_platform_app" {
  name                 = "portfolio-platform-app"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "energy_frontend" {
  name                 = "energy-frontend"
  image_tag_mutability = "MUTABLE"
}

