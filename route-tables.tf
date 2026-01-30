# public Route Table ---------------------------------------------------------------------------------------

resource "aws_route_table" "pub-rt" {
  vpc_id = aws_vpc.my-vpc.id
  route {
    cidr_block="0.0.0.0/0"
    gateway_id=aws_internet_gateway.cust-igw.id
  }
  tags = {
    Name="pub-rt"
  }
}

resource "aws_route_table_association" "pub-rt-assoc-1" {
    subnet_id =aws_subnet.pub-sub-1.id
    route_table_id = aws_route_table.pub-rt.id
  
}

resource "aws_route_table_association" "pub-rt-assoc-2" {
    subnet_id =aws_subnet.pub-sub-2.id
    route_table_id = aws_route_table.pub-rt.id
  
}


# Private Route Table ---------------------------------------------------------------------------------------

resource "aws_route_table" "pvt-rt" {
  vpc_id = aws_vpc.my-vpc.id
  route{
    cidr_block="0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.cust-nat.id
  }
  tags = {
    Name="pvt-rt"
  }
}

resource "aws_route_table_association" "frontend-assoc-1" {
  subnet_id = aws_subnet.frontend-sub-1.id
  route_table_id = aws_route_table.pvt-rt.id
}
resource "aws_route_table_association" "frontend-assoc-2" {
  subnet_id = aws_subnet.frontend-sub-2.id
  route_table_id = aws_route_table.pvt-rt.id
}
resource "aws_route_table_association" "backend-assoc-1" {
  subnet_id = aws_subnet.backend-sub-1.id
  route_table_id = aws_route_table.pvt-rt.id
}
resource "aws_route_table_association" "backend-assoc-2" {
  subnet_id = aws_subnet.backend-sub-2.id
  route_table_id = aws_route_table.pvt-rt.id
}
resource "aws_route_table_association" "rds-assoc-1" {
  subnet_id = aws_subnet.rds-sub-1.id
  route_table_id = aws_route_table.pvt-rt.id
}
resource "aws_route_table_association" "rds-assoc-2" {
  subnet_id = aws_subnet.rds-sub-2.id
  route_table_id = aws_route_table.pvt-rt.id
}