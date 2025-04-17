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

resource "aws_ecr_repository" "energy_backend" {
  name                 = "energy-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "platform_app_frontend" {
  name                 = "platform-app-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "platform_app_backend" {
  name                 = "platform-app-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "health_frontend" {
  name                 = "health-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "health_backend" {
  name                 = "health-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "luxury_travel_frontend" {
  name                 = "luxury-travel-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "luxury_travel_backend" {
  name                 = "luxury-travel-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "rpotential_google_fuzebox_frontend" {
  name                 = "rpotential-google-fuzebox-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "geo_zone_frontend" {
  name                 = "geo-zone-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "geo_zone_backend" {
  name                 = "geo-zone-backend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "rpotential_adecco_fuzebox_frontend" {
  name                 = "rpotential-adecco-fuzebox-frontend"
  image_tag_mutability = "MUTABLE"
}

resource "aws_ecr_repository" "rpotential_uop_platform" {
  name                 = "rpotential-uop-platform"
  image_tag_mutability = "MUTABLE"
}
