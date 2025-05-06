################################################################################
# S3 Buckets
################################################################################

resource "aws_s3_bucket" "platform_assets" {
  bucket = "platform-assets-bucket"

  tags = {
    Project     = "platform-prod"
    Environment = "production"
    Team        = "platform"
    CostCenter  = "engineering"
  }
}

resource "aws_s3_bucket" "platform_kube_terraform_state" {
  bucket = "platform-kube-terraform-state"

  tags = {
    Name = "Terraform State Bucket"
  }
}

resource "aws_s3_bucket_versioning" "platform_kube_terraform_state" {
  bucket = aws_s3_bucket.platform_kube_terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "platform_kube_terraform_state" {
  bucket = aws_s3_bucket.platform_kube_terraform_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "platform_mock_data" {
  bucket = "platform-mock-data"
}

resource "aws_s3_bucket_public_access_block" "platform_mock_data" {
  bucket = aws_s3_bucket.platform_mock_data.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "lovable_deployer_terraform_state" {
  bucket = "lovable-deployer-terraform-state"

  tags = {
    Project = "lovable-deployer"
    Name    = "Terraform State Bucket"
  }
}

resource "aws_s3_bucket_versioning" "lovable_deployer_terraform_state" {
  bucket = aws_s3_bucket.lovable_deployer_terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "lovable_deployer_terraform_state" {
  bucket = aws_s3_bucket.lovable_deployer_terraform_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "portfolio_example_com" {
  bucket = "portfolio.example.com"
}

resource "aws_s3_bucket" "platform_app" {
  bucket = "platform-app"
}

resource "aws_s3_bucket" "vipplay_mock_data" {
  bucket = "vipplay-mock-data"
}

resource "aws_s3_bucket_public_access_block" "vipplay_mock_data" {
  bucket = aws_s3_bucket.vipplay_mock_data.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "axesai_data" {
  bucket = "axesai-data"
}

resource "aws_s3_bucket_public_access_block" "axesai_data" {
  bucket = aws_s3_bucket.axesai_data.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
