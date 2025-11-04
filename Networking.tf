#Public Subnet 1
resource "aws_subnet" "pub-sub1" {
  vpc_id     = aws_vpc.Mohsin-VPC.id
  cidr_block = "20.0.1.0/24"
  tags = {
    Name = " Pub Sub 1"
}
}

#Private Subnet 1
resource "aws_subnet" "pvt-sub1" {
  vpc_id     = aws_vpc.Mohsin-VPC.id
  cidr_block = "20.0.2.0/24"
  tags = {
    Name = " pvt Sub_1"
}
}

#Public Subnet 2
resource "aws_subnet" "pub-sub2" {
  vpc_id     = aws_vpc.Mohsin-VPC.id
  cidr_block = "20.0.3.0/24"
  tags = {
    Name = " Pub Sub 2"
}
}

#Public Subnet 1
resource "aws_subnet" "pvt-sub2" {
  vpc_id     = aws_vpc.Mohsin-VPC.id
  cidr_block = "20.0.4.0/24"
  tags = {
    Name = " Pvt Sub 2"
}
}
