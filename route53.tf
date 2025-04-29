################################################################################
# Route 53 Hosted Zones
################################################################################

resource "aws_route53_zone" "example_com" {
  name = "example.com"
}

resource "aws_route53_zone" "vegasnightpulse" {
  name = "vegasnightpulse.com"
}

################################################################################
# example.com - A Records
################################################################################

resource "aws_route53_record" "example_com_root" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.15"]
}

resource "aws_route53_record" "example_com_www" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "www.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.15"]
}

resource "aws_route53_record" "example_com_dify" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "dify.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.18"]
}

resource "aws_route53_record" "example_com_monitoring" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "monitoring.example.com"
  type    = "A"
  ttl     = 300
  records = ["100.64.0.11"]
}

