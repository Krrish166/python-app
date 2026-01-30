resource "aws_internet_gateway" "cust-igw" {
  vpc_id = aws_vpc.my-vpc.id

}

resource "aws_eip" "nat-eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "cust-nat" {
    allocation_id = aws_eip.nat-eip.id
    subnet_id = aws_subnet.pub-sub-1.id
}
