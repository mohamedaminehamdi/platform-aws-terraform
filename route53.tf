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

################################################################################
# example.com - Alias Records (EKS NLB)
################################################################################

resource "aws_route53_record" "example_com_argocd" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "argocd.example.com"
  type    = "A"

  alias {
    name                   = "ac00d11aec5ee46b499f4e5b7cf6dd06-a1b19ee65ed7d23f.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "example_com_dev" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "dev.example.com"
  type    = "A"

  alias {
    name                   = "ac00d11aec5ee46b499f4e5b7cf6dd06-a1b19ee65ed7d23f.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "example_com_api_dev" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "api.dev.example.com"
  type    = "A"

  alias {
    name                   = "ac00d11aec5ee46b499f4e5b7cf6dd06-a1b19ee65ed7d23f.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}

################################################################################
# example.com - ACM Validation Records
################################################################################

resource "aws_route53_record" "demo_example_com_validation" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "_f4ea409d779d3eabed5d9698698a29f2.demo.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["_1854efb7b8b0ffde169345cbd4837be7.xlfgrmvvlj.acm-validations.aws."]
}

resource "aws_route53_record" "api_example_com_validation" {
  zone_id = aws_route53_zone.example_com.zone_id
  name    = "_b58cf6ee680aa13ddcaa73cf0103d17b.api.example.com"
  type    = "CNAME"
  ttl     = 300
  records = ["_9e5145df2faead1c64ea742812329fa1.xlfgrmvvlj.acm-validations.aws."]
}

################################################################################
# vegasnightpulse.com - Records
################################################################################

resource "aws_route53_record" "vnp_root" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "vegasnightpulse.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.16"]
}

resource "aws_route53_record" "vnp_www" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "www.vegasnightpulse.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.16"]
}

resource "aws_route53_record" "vnp_demo" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "demo.vegasnightpulse.com"
  type    = "A"
  ttl     = 300
  records = ["203.0.113.17"]
}

resource "aws_route53_record" "vnp_argocd" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "argocd.platform.vegasnightpulse.com"
  type    = "A"

  alias {
    name                   = "a46868e1385a6488c9331224774fbc35-45c4a39d4e65e01d.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "vnp_staging_api" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "staging-api.platform.vegasnightpulse.com"
  type    = "A"

  alias {
    name                   = "a46868e1385a6488c9331224774fbc35-45c4a39d4e65e01d.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "vnp_staging_app" {
  zone_id = aws_route53_zone.vegasnightpulse.zone_id
  name    = "staging-app.platform.vegasnightpulse.com"
  type    = "A"

  alias {
    name                   = "a46868e1385a6488c9331224774fbc35-45c4a39d4e65e01d.elb.us-west-2.amazonaws.com"
    zone_id                = "Z18D5FSROUN65G"
    evaluate_target_health = true
  }
}
