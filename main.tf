resource "aws_vpc" "opf_vpc" {
    cidr_block = "10.0.0.0/16"

        tags = {
            Name = "opf_vpc"
        }
}

resource "aws_subnet" "opf_subnet_us_east_1a" {
    vpc_id            = aws_vpc.opf_vpc.id
    cidr_block        = "10.0.1.0/24"
    availability_zone = "us-east-1a"

    tags = {
        Name = "opf_subnet"
    }
}
resource "aws_subnet" "opf_subnet_us_east_1b" {
    vpc_id            = aws_vpc.opf_vpc.id
    cidr_block        = "10.0.2.0/24"
    availability_zone = "us-east-1b"

    tags = {
        Name = "opf_subnet"
    }
}
resource "aws_route_table" "opf_route_table" {
    vpc_id = aws_vpc.opf_vpc.id

    tags = {
        Name = "opf_route_table"
    }
}
resource "aws_route_table_association" "opf_route_table_association_us_east_1a" {
    subnet_id      = aws_subnet.opf_subnet_us_east_1a.id
    route_table_id = aws_route_table.opf_route_table.id
}
resource "aws_route_table_association" "opf_route_table_association_us_east_1b" {
    subnet_id      = aws_subnet.opf_subnet_us_east_1b.id
    route_table_id = aws_route_table.opf_route_table.id
}
resource "aws_internet_gateway" "opf_internet_gateway" {
    vpc_id = aws_vpc.opf_vpc.id

    tags = {
        Name = "opf_internet_gateway"
    }
  
}
resource  "aws_route" "opf_route" {
    route_table_id         = aws_route_table.opf_route_table.id
    destination_cidr_block = "0.0.0.0/0"
      gateway_id             = aws_internet_gateway.opf_internet_gateway.id
}
resource   "aws_security_group" "opf_security_group" {
    name        = "opf_security_group"
    description = "Allow SSH and HTTP"
    vpc_id      = aws_vpc.opf_vpc.id

    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
        ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "opf_instance"{
    ami = "ami-077b05da33b42e8ba"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.opf_security_group.id]
    subnet_id = aws_subnet.opf_subnet_us_east_1a.id
    associate_public_ip_address = true
      user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Hello from hrk 1 (us-east-1a)</h1>" > /var/www/html/index.html
              EOF
                user_data_replace_on_change = true
  tags = {
    Name = "opf_ec2_1a"
  }
}
resource "aws_instance" "opf_instance2"{
    ami = "ami-077b05da33b42e8ba"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.opf_security_group.id]
    subnet_id = aws_subnet.opf_subnet_us_east_1b.id
    associate_public_ip_address = true
      user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Hello from Instance1 2 (us-east-1b)</h1>" > /var/www/html/index.html

              EOF
                              user_data_replace_on_change = true

  tags = {
    Name = "opf_ec2_1b"
  }
}

