############# VPC ##############
# VPC
resource "aws_vpc" "VPCITMIacVSode" {
  cidr_block           = var.vpc_cdir
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "VPCITMIacVSode" }
}

# Subnet
resource "aws_subnet" "SUBNET_ITMIaC_1_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVSode.id
  cidr_block              = var.subnet_1_cidr
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
}

# Internet Gateway (solo el IGW)
resource "aws_internet_gateway" "IG_ITMIaC_VSCode" {
  tags = { Name = "IG_ITMIaC_VSCode" }
}

# Adjunte del IGW a la VPC
resource "aws_internet_gateway_attachment" "IG_Attach" {
  internet_gateway_id = aws_internet_gateway.IG_ITMIaC_VSCode.id
  vpc_id              = aws_vpc.VPCITMIacVSode.id
}

# Route Table (depende del adjunte)
resource "aws_route_table" "RT_ITMIaC_VSCode" {
  vpc_id = aws_vpc.VPCITMIacVSode.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IG_ITMIaC_VSCode.id
  }

  depends_on = [aws_internet_gateway_attachment.IG_Attach]

  tags = { Name = "RT_ITMIaC_VSCode" }
}

# (Opcional) hacerla la main route table de la VPC
resource "aws_main_route_table_association" "RT_AssociationJoomla" {
  vpc_id         = aws_vpc.VPCITMIacVSode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}


resource "aws_network_acl" "NACL_ITM_VSCode_Public"{
    vpc_id = aws_vpc.VPCITMIacVSode.id
    subnet_ids = [aws_subnet.SUBNET_ITMIaC_1_VSCode.id]

    egress = [{
        protocol = "-1"
        rule_no = 100
        action = "allow"
        cidr_block = "0.0.0.0/0"
        from_port = 0
        to_port = 0
         icmp_code        = null
        icmp_type        = null
        ipv6_cidr_block  = null
    }]

    ingress = [{
        protocol = "tcp"
        rule_no = 200
        action = "allow"
        cidr_block = "0.0.0.0/0"
        from_port = 80
        to_port = 80
         icmp_code        = null
        icmp_type        = null
        ipv6_cidr_block  = null
    }]
}