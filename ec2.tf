resource "aws_instance" "Mohsin-S1" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.pub-sub2.id

  tags = {
    Name = "Mohsin-server-1"
}
}



resource "aws_instance" "Mohsin-S2" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.pub-sub2.id

  tags = {
    Name = "Mohsin-server-2"
}
}

resource "aws_instance" "Mohsin-S3" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.pub-sub2.id

  tags = {
    Name = "Mohsin-server-3"
}
}