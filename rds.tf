resource "aws_db_subnet_group" "rds_sub-grp" {
  name = "rds-sub-grp"
  subnet_ids = [aws_subnet.rds-sub-1.id,aws_subnet.rds-sub-2.id]
  tags = {
    Name="my-rds-subnet-grp"
  }
  depends_on = [ aws_subnet.rds-sub-1,aws_subnet.rds-sub-2 ]
}


resource "aws_db_instance" "rds" {
  allocated_storage      = 20
  identifier = "my-db-instance"
  db_subnet_group_name   = aws_db_subnet_group.rds_sub-grp.name
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  multi_az               = true
  db_name                = "books"
  username               = "mydbuser"
  password               = "bijaya123"
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  depends_on = [aws_db_subnet_group.rds_sub-grp]
  publicly_accessible = false
  backup_retention_period = 7

  
  tags = {
    DB_identifier = "my-db-instance"
  }
}


