resource "aws_vpc" "Mohsin-VPC" {
  cidr_block       = "20.0.0.0/16"
  region = "us-east-1"
  instance_tenancy = "default"

  tags = {
    Name = "Mohsin-VPC"
  }
}