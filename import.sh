#!/bin/bash
# Import script for Platform AWS Terraform
# Run each command one at a time, checking for errors

set -e

echo "=== Importing Platform VPC ==="
terraform import aws_vpc.platform vpc-08f681ece6748af4b
terraform import aws_subnet.platform_public_1 subnet-0f6c85d00b7b2fa72
terraform import aws_subnet.platform_public_2 subnet-07a1c87fc8cf42d1d
terraform import aws_subnet.platform_private_1 subnet-089e148435660eedb
terraform import aws_subnet.platform_private_2 subnet-0dba7df12bb648eb5
terraform import aws_internet_gateway.platform igw-0aa1fdd4166b1b332
terraform import aws_eip.platform_nat eipalloc-08e3a7470d8e06db9
terraform import aws_nat_gateway.platform nat-09a90f8d2e4e3af46
terraform import aws_route_table.platform_public rtb-0d523e39fb7f23a15
terraform import aws_route_table.platform_private rtb-0536f5b4db6bfcde9
terraform import aws_route_table_association.platform_public_1 subnet-0f6c85d00b7b2fa72/rtb-0d523e39fb7f23a15
terraform import aws_route_table_association.platform_public_2 subnet-07a1c87fc8cf42d1d/rtb-0d523e39fb7f23a15
terraform import aws_route_table_association.platform_private_1 subnet-089e148435660eedb/rtb-0536f5b4db6bfcde9
terraform import aws_route_table_association.platform_private_2 subnet-0dba7df12bb648eb5/rtb-0536f5b4db6bfcde9

echo "=== Importing Platform VPC Security Groups ==="
terraform import aws_security_group.bastion sg-0c632cda1c538aaed
terraform import aws_security_group.frontend_alb sg-0c8aa28bf49857910
terraform import aws_security_group.backend_alb sg-026281bc58f6e9008
terraform import aws_security_group.frontend_instance sg-0ea01d8138a351913
terraform import aws_security_group.backend_instance sg-0856cb8fe1e6e4055

echo "=== Importing Platform VPC EC2 ==="
terraform import aws_instance.bastion i-0bf32c7cc574103cd
terraform import aws_instance.frontend i-0b67a38b1ae2caf4b
terraform import aws_instance.backend i-04028ee6b85a75320

