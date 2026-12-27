data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] 

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_vpc" "web-server" {
    cidr_block = "10.0.0.0/16"
    

  tags = {
    Name = "Web-server"
    environment = var.environment
  }
  

}

resource "aws_security_group" "web_server" {
  name        = "web-server"
  description = "Allow SSH inbound and all outbound traffic"
  vpc_id      = aws_vpc.web-server.id
}

resource "aws_vpc_security_group_egress_rule" "allow_ssh_outbound" {
  security_group_id = aws_security_group.web_server.id
  cidr_ipv4         = "0.0.0.0/0" # Replace with your target subnet CIDR or IP/32
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_inbound" {
  security_group_id = aws_security_group.web_server.id
  cidr_ipv4         = "0.0.0.0/0" # Replace with your public IP/32
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

}

resource "aws_vpc_security_group_ingress_rule" "allow_http_inbound" {
  security_group_id = aws_security_group.web_server.id
  cidr_ipv4         = "0.0.0.0/0" # Replace with your public IP/32
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

}

resource "aws_internet_gateway" "web-server_igw" {
  vpc_id = aws_vpc.web-server.id 

  tags = {
    Name = "web-server_igw"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.web-server.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.web-server_igw.id
  }

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.web-server.id
  route_table_id = aws_route_table.public_rt.id
}



resource "aws_subnet" "web-server" {
  vpc_id     = aws_vpc.web-server.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-1b"  

  tags = {
    Name = "web-server"
  }
  
}




resource "aws_key_pair" "connection_key" {
  key_name = "connection-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}


resource "aws_instance" "virtual_machine" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    key_name = aws_key_pair.connection_key.key_name
    subnet_id = aws_subnet.web-server.id
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.web_server.id]
    user_data = file("user_data.sh")
    user_data_replace_on_change = true

    tags = {
        Name = var.machine_name
        environment = var.environment
    }

}