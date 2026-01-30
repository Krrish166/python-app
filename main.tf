# creating key pair
resource "aws_key_pair" "my-key" {
    key_name   = "my-key"
    public_key = file("~/.ssh/id_ed25519.pub")
}

# bastion ec2 instance
resource "aws_instance" "bastion" {
  ami="ami-0ff5003538b60d5ec"
  instance_type = "t2.micro"
  tags = {
    Name="bastion"
  }
  subnet_id = aws_subnet.pub-sub-1.id
  key_name = aws_key_pair.my-key.key_name
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]
}

# frontend ec2 instance
resource "aws_instance" "frontend" {
  ami="ami-0ff5003538b60d5ec"
  instance_type = "t3.small"
  tags = {
    Name="frontend"
  }
  subnet_id = aws_subnet.frontend-sub-1.id
  vpc_security_group_ids = [aws_security_group.frontend_sg.id]



  key_name = aws_key_pair.my-key.key_name
}


# backend ec2 instance
resource "aws_instance" "backend" {
  ami="ami-0ff5003538b60d5ec"
  instance_type = "t2.micro"
  tags = {
    Name="backend"
  }
  subnet_id = aws_subnet.backend-sub-1.id
  vpc_security_group_ids = [aws_security_group.backend_sg.id]
  key_name = aws_key_pair.my-key.key_name




  depends_on = [ aws_db_instance.rds ]
}









