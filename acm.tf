################################################################################
# ACM Certificates
################################################################################

resource "aws_acm_certificate" "demo_example_com" {
  domain_name       = "demo.example.com"
  validation_method = "DNS"

  tags = {
    Name = "demo.example.com"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate" "api_example_com" {
  domain_name       = "api.example.com"
  validation_method = "DNS"

  tags = {
    Name = "api.example.com"
  }

  lifecycle {
    create_before_destroy = true
  }
}
