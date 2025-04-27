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

