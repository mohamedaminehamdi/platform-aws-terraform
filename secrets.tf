################################################################################
# Secrets Manager
################################################################################

resource "aws_secretsmanager_secret" "platform_staging_backend" {
  name = "platform-staging-backend"
}

resource "aws_secretsmanager_secret" "platform_staging_frontend" {
  name = "platform-staging-frontend"
}

resource "aws_secretsmanager_secret" "platform_prod_backend" {
  name = "platform-prod-backend"
}

resource "aws_secretsmanager_secret" "platform_prod_frontend" {
  name = "platform-prod-frontend"
}
