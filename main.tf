resource "aws_vpc" "vpc2" {
  cidr_block = var.mynetworkinfo.vpc_cidr
  tags = {
    Name = var.mynetworkinfo.vpc_name
  }
}
resource "aws_subnet" "publicsubnets" {
  count = local.value
  vpc_id = aws_vpc.vpc2.id
  cidr_block = var.mynetworkinfo.pubsubnets[0].pubsubnetcidr[count.index]
  availability_zone = var.mynetworkinfo.pubsubnets[0].pubsubnetsaz[count.index]
  tags = {
    Name = var.mynetworkinfo.pubsubnets[0].pubsubnetnames[count.index]
  }
}
resource "aws_subnet" "privatesubnets" {
  count = local.pr_value
  vpc_id = aws_vpc.vpc2.id
  cidr_block = var.mynetworkinfo.prisubnets[0].prisubnetcidr[count.index]
  availability_zone = var.mynetworkinfo.prisubnets[0].prisubnetsaz[count.index]
  tags = {
    Name = var.mynetworkinfo.prisubnets[0].prisubnetnames[count.index]
  }
}
resource "aws_route_table" "myroute" {
  vpc_id = aws_vpc.vpc2.id
  tags = {
    Name = "myroute"
  }
  route {
    gateway_id = aws_internet_gateway.myownigw.id
    cidr_block = "0.0.0.0/0"
  }
}
resource "aws_route_table" "myownroute" {
  vpc_id = aws_vpc.vpc2.id
  tags = {
    Name = "myntrroute"
  }
  route {
    nat_gateway_id = aws_nat_gateway.myownnat.id
    cidr_block = "0.0.0.0/0"
  }
}
resource "aws_nat_gateway" "myownnat" {
   connectivity_type = "private"
   subnet_id = aws_subnet.privatesubnets.id
  
}
resource "aws_internet_gateway" "myownigw" {
  vpc_id = aws_vpc.vpc2.id
  tags = {
    Name = "myigw"
  }
}
resource "aws_route_table_association" "mypubroute" {
  count = local.value
  route_table_id = aws_route_table.myroute.id
  subnet_id = aws_subnet.publicsubnets[count.index].id
}
resource "aws_route_table_association" "mypriroute" {
  count = local.pr_value
  route_table_id = aws_route_table.myownroute.id
  subnet_id = aws_subnet.privatesubnets[count.index].id
}
resource "aws_security_group" "group1" {
  name = "security1"
  vpc_id = aws_vpc.vpc2.id
  ingress {
     from_port = 22
     to_port = 22
     protocol = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
  }
}
data "aws_ami" "ami1" {
    filter {
      name = "name"
      values = ["ubuntu-minimal/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-minimal-20250615"]
    }
    owners = ["099720109477"]
  
}
resource "aws_instance" "myec22" {
    ami = data.aws_ami.ami1.id
    instance_type = "t3.micro"
    key_name = aws_key_pair.ownkey.key_name
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.group1.id]
    subnet_id = aws_subnet.privatesubnets.id
     tags = {
      Name = "ec2"
    }
}
resource "aws_key_pair" "ownkey" {
    public_key = file("~/.ssh/id_ed25519.pub")
    key_name = "mysshownkey"
  
}
  
