# Internet Gateway
resource "aws_internet_gateway" "Mohsin_IGW" {
  vpc_id = aws_vpc.Mohsin-VPC.id

  tags = {
    Name = "Mohsin-IGW"
  }
}

# Public Route Table
resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.Mohsin-VPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Mohsin_IGW.id
  }

  tags = {
    Name = "Mohsin-Pub-RT"
  }
}

# Private Route Table
resource "aws_route_table" "Private_route" {
  vpc_id = aws_vpc.Mohsin-VPC.id

  tags = {
    Name = "Mohsin-Pvt-RT"
  }
}


# Private subnet Association
resource "aws_route_table_association" "pvt-sub1" {
  subnet_id      = aws_subnet.pvt-sub1.id
  route_table_id = aws_route_table.Private_route.id

}

# Public subnet Association
resource "aws_route_table_association" "pub-sub1" {
  subnet_id      = aws_subnet.pub-sub1.id
  route_table_id = aws_route_table.public_route.id
}

