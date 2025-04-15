################################################################################
# Default VPC - Data Sources
################################################################################

data "aws_vpc" "default" {
  default = true
}

data "aws_internet_gateway" "default" {
  filter {
    name   = "attachment.vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_subnet" "default_2a" {
  id = "subnet-0f57f16f14485b883"
}

data "aws_subnet" "default_2b" {
  id = "subnet-043612fe3b962e3ed"
}

data "aws_subnet" "default_2c" {
  id = "subnet-0fd2fe28f1cd8a7a5"
}

data "aws_subnet" "default_2d" {
  id = "subnet-0f9e5164cd3aaa6cb"
}

################################################################################
# Default VPC Security Groups
################################################################################

# NetBird VPN Security Group
resource "aws_security_group" "netbird_vpn" {
  name        = "NetBird VPN Security"
  description = "NetBird VPN Security"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 51820
    to_port     = 51820
    protocol    = "udp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "WireGuard"
  }

  ingress {
    from_port   = 33073
    to_port     = 33073
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "NetBird Admin Panel"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "netbird-vpn-sg"
  }
}

# launch-wizard-1 (rpotential-google-fuzebox-fontend)
resource "aws_security_group" "launch_wizard_1" {
  name        = "launch-wizard-1"
  description = "launch-wizard-1 created 2025-08-21T14:09:55.513Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-2 (luxury-travel)
resource "aws_security_group" "launch_wizard_2" {
  name        = "launch-wizard-2"
  description = "launch-wizard-2 created 2025-07-28T21:13:25.929Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-3 (platform-landing)
resource "aws_security_group" "launch_wizard_3" {
  name        = "launch-wizard-3"
  description = "launch-wizard-3 created 2025-07-21T14:51:36.289Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-4 (infisical - restricted to NetBird VPN IP)
resource "aws_security_group" "launch_wizard_4" {
  name        = "launch-wizard-4"
  description = "launch-wizard-4 created 2025-07-23T12:06:49.791Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-5 (tools - restricted to NetBird VPN IP)
resource "aws_security_group" "launch_wizard_5" {
  name        = "launch-wizard-5"
  description = "launch-wizard-5 created 2025-07-23T18:06:54.082Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32", "203.0.113.13/32"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.12/32", "203.0.113.13/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-6 (rpotential)
resource "aws_security_group" "launch_wizard_6" {
  name        = "launch-wizard-6"
  description = "launch-wizard-6 created 2025-08-01T10:12:44.627Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-8 (dify-aws)
resource "aws_security_group" "launch_wizard_8" {
  name        = "launch-wizard-8"
  description = "launch-wizard-8 created 2025-08-05T08:32:29.948Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8001
    to_port     = 8001
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-10 (geofan)
resource "aws_security_group" "launch_wizard_10" {
  name        = "launch-wizard-10"
  description = "launch-wizard-10 created 2025-08-13T09:37:05.949Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-12 (health)
resource "aws_security_group" "launch_wizard_12" {
  name        = "launch-wizard-12"
  description = "launch-wizard-12 created 2025-08-14T13:46:22.498Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-13 (platform-staging)
resource "aws_security_group" "launch_wizard_13" {
  name        = "launch-wizard-13"
  description = "launch-wizard-13 created 2025-08-16T00:18:07.755Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

# launch-wizard-16 (platform-app)
resource "aws_security_group" "launch_wizard_16" {
  name        = "launch-wizard-16"
  description = "launch-wizard-16 created 2025-09-08T14:19:04.600Z"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [description]
  }
}

################################################################################
# Default VPC - EC2 Instances (Running)
################################################################################

resource "aws_instance" "platform_landing" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.micro"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_3.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "platform-landing"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "infisical" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.small"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_4.id]
  key_name               = aws_key_pair.infisical_access.key_name

  tags = {
    Name = "infisical server"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "netbird_vpn" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.small"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.netbird_vpn.id]
  key_name               = aws_key_pair.netbird_access.key_name
  source_dest_check      = false

  tags = {
    Name = "netbird-vpn"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "tools" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.small"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_5.id]
  key_name               = aws_key_pair.webserver_access.key_name

  tags = {
    Name = "tools"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "dify_aws" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.xlarge"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_8.id]
  key_name               = aws_key_pair.platform_ec2_access.key_name

  tags = {
    Name = "dify-aws"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "rpotential" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.large"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_6.id]
  key_name               = aws_key_pair.webserver_access.key_name

  tags = {
    Name = "rpotential"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "platform_app" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.xlarge"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_16.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "platform-app"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "rpotential_google_fuzebox" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.medium"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_1.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "rpotential-google-fuzebox-fontend"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

################################################################################
# Default VPC - EC2 Instances (Stopped)
################################################################################

resource "aws_instance" "geofan" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.small"
  subnet_id              = data.aws_subnet.default_2c.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_10.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "geofan"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "health" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.large"
  subnet_id              = data.aws_subnet.default_2c.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_12.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "health"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "platform_staging" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.small"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_13.id]
  key_name               = aws_key_pair.platform_ec2_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "platform-staging"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

resource "aws_instance" "luxury_travel" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.large"
  subnet_id              = data.aws_subnet.default_2b.id
  vpc_security_group_ids = [aws_security_group.launch_wizard_2.id]
  key_name               = aws_key_pair.webserver_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.pull_ecr.name

  tags = {
    Name = "luxury-travel"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

################################################################################
# Default VPC - Elastic IPs
################################################################################

resource "aws_eip" "platform_landing" {
  instance = aws_instance.platform_landing.id
  domain   = "vpc"
}

resource "aws_eip" "netbird_vpn" {
  instance = aws_instance.netbird_vpn.id
  domain   = "vpc"

  tags = {
    Name = "NetBird VPN"
  }
}

################################################################################
# Unattached Elastic IPs
################################################################################

resource "aws_eip" "unattached_4" {
  domain = "vpc"
}
