resource "aws_vpc" "main" {
    cidr_block = "10.10.0.0/16"
    tags = {
        Name = "main"
    }
}

resource "aws_subnet" "public" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.10.10.0/24"
    tags = {
        Name = "public"
    }
}

resource "aws_subnet" "private" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.10.20.0/24"
    tags = {
        Name = "private"
    }
}

resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id
    tags = {
        Name = "main-igw"
    }    
}