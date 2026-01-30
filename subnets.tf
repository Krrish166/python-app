
resource "aws_subnet" "pub-sub-1" {
  vpc_id                  = aws_vpc.my-vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true   #make it public subnet
}

resource "aws_subnet" "pub-sub-2" {
  vpc_id                  = aws_vpc.my-vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true # make it public subnet
}

resource "aws_subnet" "frontend-sub-1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.3.0/24"
  availability_zone = "ap-south-1a"
}

resource "aws_subnet" "frontend-sub-2" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.4.0/24"
  availability_zone = "ap-south-1b"
}

resource "aws_subnet" "backend-sub-1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.5.0/24"
  availability_zone = "ap-south-1a"
}

resource "aws_subnet" "backend-sub-2" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.6.0/24"
  availability_zone = "ap-south-1b"
}

resource "aws_subnet" "rds-sub-1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.7.0/24"
  availability_zone = "ap-south-1a"
}

resource "aws_subnet" "rds-sub-2" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = "10.0.8.0/24"
  availability_zone = "ap-south-1b"
}
