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

resource "aws_route53_record" "example_com_pay" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "pay.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.20"]
}

resource "aws_route53_record" "example_com_rpotential" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "rpotential.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.19"]
}

resource "aws_route53_record" "example_com_rpotential_fuzebox" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "rpotential.fuzebox.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.19"]
}

resource "aws_route53_record" "example_com_rpotential_google_fuzebox" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "rpotential.google.fuzebox.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.11"]
}

resource "aws_route53_record" "example_com_rpotential_adecco_fuzebox" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "rpotential.adecco.fuzebox.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.11"]
}

resource "aws_route53_record" "example_com_uop_pipeline_launchpad" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "uop-pipeline-launchpad.rpotential.fuzebox.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.11"]
}

resource "aws_route53_record" "example_com_orangezone" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "orangezone.vipplayinc.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.14"]
}

resource "aws_route53_record" "example_com_api_orangezone" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "api.orangezone.vipplayinc.example.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.14"]
}

################################################################################
# example.com - CNAME Records
################################################################################

resource "aws_route53_record" "example_com_demo" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "demo.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["platform-frontend-alb-2055110043.us-west-2.elb.amazonaws.com"]
}

resource "aws_route53_record" "example_com_api" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "api.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["platform-backend-alb-1896036129.us-west-2.elb.amazonaws.com"]
}

