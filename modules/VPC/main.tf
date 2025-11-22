############# VPC ##############
# VPC
resource "aws_vpc" "VPCITMIacVScode" {
  cidr_block           = var.vpc_cidr
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name        = var.vpc_name
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 1
resource "aws_subnet" "SUBNET_ITMIaC_1_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_1_cidr
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-FRONT-1"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 2
resource "aws_subnet" "SUBNET_ITMIaC_2_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_2_cidr
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-FRONT-2"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 3
resource "aws_subnet" "SUBNET_ITMIaC_3_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_3_cidr
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-BACK-1"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 4
resource "aws_subnet" "SUBNET_ITMIaC_4_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_4_cidr
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-BACK-2"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 5
resource "aws_subnet" "SUBNET_ITMIaC_5_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_5_cidr
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-DB-1"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Subnet 6
resource "aws_subnet" "SUBNET_ITMIaC_6_VSCode" {
  vpc_id                  = aws_vpc.VPCITMIacVScode.id
  cidr_block              = var.subnet_6_cidr
  availability_zone       = var.availability_zones[1]
  map_public_ip_on_launch = true
  tags = {
    Name        = "SN-ITM-LABIaCVScode-SN-DB-2"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Internet Gateway (solo el IGW)
resource "aws_internet_gateway" "IG_ITMIaC_VSCode" {
  tags = {
    Name        = "IG_ITMIaC_VSCode"
    Environment = var.environment
    Owner       = var.owner
  }
}

# Adjunte del IGW a la VPC
resource "aws_internet_gateway_attachment" "IG_Attach" {
  internet_gateway_id = aws_internet_gateway.IG_ITMIaC_VSCode.id
  vpc_id              = aws_vpc.VPCITMIacVScode.id
}

# Route Table (depende del adjunte)
resource "aws_route_table" "RT_ITMIaC_VSCode" {
  vpc_id = aws_vpc.VPCITMIacVScode.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IG_ITMIaC_VSCode.id
  }

  depends_on = [aws_internet_gateway_attachment.IG_Attach]

  tags = {
    Name        = "RT_ITMIaC_VSCode"
    Environment = var.environment
    Owner       = var.owner
  }
}

# (Opcional) hacerla la main route table de la VPC
resource "aws_main_route_table_association" "RT_AssociationJoomla" {
  vpc_id         = aws_vpc.VPCITMIacVScode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 1 associations
resource "aws_route_table_association" "assoc_front_1" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_1_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 2 associations
resource "aws_route_table_association" "assoc_front_2" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_2_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 3 associations
resource "aws_route_table_association" "assoc_back_1" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_3_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 4 associations
resource "aws_route_table_association" "assoc_back_2" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_4_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 5 associations
resource "aws_route_table_association" "assoc_db_1" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_5_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Subnet 6 associations
resource "aws_route_table_association" "assoc_db_2" {
  subnet_id      = aws_subnet.SUBNET_ITMIaC_6_VSCode.id
  route_table_id = aws_route_table.RT_ITMIaC_VSCode.id
}

# Network ACL
resource "aws_network_acl" "NACL_ITM_VSCode_Public" {
  vpc_id     = aws_vpc.VPCITMIacVScode.id
  subnet_ids = [aws_subnet.SUBNET_ITMIaC_1_VSCode.id, aws_subnet.SUBNET_ITMIaC_2_VSCode.id]

  egress = [{
    protocol         = "tcp"
    rule_no          = 100
    action           = "allow"
    cidr_block       = "0.0.0.0/0"
    from_port        = 1025
    to_port          = 65535
    icmp_code        = null
    icmp_type        = null
    ipv6_cidr_block  = null
  }]

  ingress = [{
    protocol         = "tcp"
    rule_no          = 200
    action           = "allow"
    cidr_block       = "0.0.0.0/0"
    from_port        = 80
    to_port          = 80
    icmp_code        = null
    icmp_type        = null
    ipv6_cidr_block  = null
  },
  {
    protocol         = "tcp"
    rule_no          = 205
    action           = "allow"
    cidr_block       = "0.0.0.0/0"
    from_port        = 443
    to_port          = 443
    icmp_code        = null
    icmp_type        = null
    ipv6_cidr_block  = null
  },
  {
    protocol         = "-1"
    rule_no          = 100
    action           = "allow"
    cidr_block       = "192.168.16.64/26"
    from_port        = 0
    to_port          = 0
    icmp_code        = null
    icmp_type        = null
    ipv6_cidr_block  = null
  }]

  tags = {
    Name        = "NACL_ITMIaC_VSCode"
    Environment = var.environment
    Owner       = var.owner
  }
}
