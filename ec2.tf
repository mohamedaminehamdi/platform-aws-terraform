################################################################################
# EC2 Instances - Platform VPC
################################################################################

################################################################################
# Bastion Host
################################################################################

resource "aws_instance" "bastion" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t2.medium"
  subnet_id              = aws_subnet.platform_public_1.id
  vpc_security_group_ids = [aws_security_group.bastion.id]
  key_name               = aws_key_pair.platform_ec2_access.key_name

  tags = {
    Name = "bastion"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

################################################################################
# Frontend Instance
################################################################################

resource "aws_instance" "frontend" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t3.medium"
  subnet_id              = aws_subnet.platform_private_1.id
  vpc_security_group_ids = [aws_security_group.frontend_instance.id]
  key_name               = aws_key_pair.platform_ec2_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.platform_ec2_role.name

  tags = {
    Name = "platform-frontend"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}

################################################################################
# Backend Instance
################################################################################

resource "aws_instance" "backend" {
  ami                    = "ami-0b8c6b923777519db"
  instance_type          = "t3.xlarge"
  subnet_id              = aws_subnet.platform_private_1.id
  vpc_security_group_ids = [aws_security_group.backend_instance.id]
  key_name               = aws_key_pair.platform_ec2_access.key_name
  iam_instance_profile   = aws_iam_instance_profile.platform_ec2_role.name

  tags = {
    Name = "platform-backend"
  }

  lifecycle {
    ignore_changes = [ami, user_data, user_data_base64, launch_template]
  }
}
