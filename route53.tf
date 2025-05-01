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

resource "aws_route53_record" "example_com_archie" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "archie.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["a7df0caaf50361e3.vercel-dns-017.com"]
}

################################################################################
# example.com - Clerk Records
################################################################################

resource "aws_route53_record" "example_com_accounts" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "accounts.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["accounts.clerk.services"]
}

resource "aws_route53_record" "example_com_clerk" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "clerk.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["frontend-api.clerk.services"]
}

resource "aws_route53_record" "example_com_clkmail" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "clkmail.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["mail.ipy6k666pbzr.clerk.services"]
}

resource "aws_route53_record" "example_com_clk_dkim" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "clk._domainkey.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["dkim1.ipy6k666pbzr.clerk.services"]
}

resource "aws_route53_record" "example_com_clk2_dkim" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "clk2._domainkey.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["dkim2.ipy6k666pbzr.clerk.services"]
}

################################################################################
# example.com - MX Record (Google Workspace)
################################################################################

resource "aws_route53_record" "example_com_mx" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "example.com"
  type    = "MX"
  ttl     = 3600
  records = [
    "1 ASPMX.L.GOOGLE.COM",
    "5 ALT1.ASPMX.L.GOOGLE.COM",
    "5 ALT2.ASPMX.L.GOOGLE.COM",
    "10 ALT3.ASPMX.L.GOOGLE.COM",
    "10 ALT4.ASPMX.L.GOOGLE.COM",
  ]
}

################################################################################
# example.com - TXT Record (SPF)
################################################################################

resource "aws_route53_record" "example_com_txt" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "example.com"
  type    = "TXT"
  ttl     = 300
  records = ["v=spf1 include:_spf.google.com ~all"]
}

