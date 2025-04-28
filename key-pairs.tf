################################################################################
# SSH Key Pairs
################################################################################

resource "aws_key_pair" "webserver_access" {
  key_name   = "webserver-access"
  public_key = "ssh-rsa PLACEHOLDER"

  lifecycle {
    ignore_changes = [public_key]
  }
}

resource "aws_key_pair" "netbird_access" {
  key_name   = "NetBird-access"
  public_key = "ssh-rsa PLACEHOLDER"

  lifecycle {
    ignore_changes = [public_key]
  }
}

resource "aws_key_pair" "infisical_access" {
  key_name   = "infisical-access"
  public_key = "ssh-rsa PLACEHOLDER"

  lifecycle {
    ignore_changes = [public_key]
  }
}

resource "aws_key_pair" "platform_ec2_access" {
  key_name   = "platform-ec2-access"
  public_key = "ssh-rsa PLACEHOLDER"

  lifecycle {
    ignore_changes = [public_key]
  }
}
