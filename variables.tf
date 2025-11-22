variable "aws_region"{
    default = "us-east-1"
}

# variable credentials 
variable "aws_profile" {
    default = "default"
}

variable "shared_credentials_file"{
    default = "/root/.aws/credentials"
}

# VPC CIDR Block
variable "vpc_cdir" {
    type = map(string)
    default = {
        "default" = "192.168.16.0/24"
        "dev"     = "192.168.17.0/24"
    }
}

# VPC Name
variable "vpc_name" {
    type = map(string)
    default = {
        "default" = "VPCITMIacVScode-Default"
        "dev"     = "VPCITMIacVScode-Dev"
    }
}

# Subnet 1 CIDR (Frontend 1)
variable "subnet_1_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.0/27"
        "dev"     = "192.168.17.0/27"
    }
}

# Subnet 2 CIDR (Frontend 2)
variable "subnet_2_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.32/27"
        "dev"     = "192.168.17.32/27"
    }
}

# Subnet 3 CIDR (Backend 1)
variable "subnet_3_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.64/27"
        "dev"     = "192.168.17.64/27"
    }
}

# Subnet 4 CIDR (Backend 2)
variable "subnet_4_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.96/27"
        "dev"     = "192.168.17.96/27"
    }
}

# Subnet 5 CIDR (Database 1)
variable "subnet_5_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.128/27"
        "dev"     = "192.168.17.128/27"
    }
}

# Subnet 6 CIDR (Database 2)
variable "subnet_6_cidr" {
    type = map(string)
    default = {
        "default" = "192.168.16.160/27"
        "dev"     = "192.168.17.160/27"
    }
}

# EC2 Variables

# AWS KeyPair
variable "aws_keypair" {
    type = map(string)
    default = {
        "default" = "vockey"
        "dev"     = "vockey"
    }
}

# EC2 Wordpress AMI
variable "ec2_wordpress_ami" {
    type = map(string)
    default = {
        "default" = "ami-085386e29e44dacd7"
        "dev"     = "ami-085386e29e44dacd7"
    }
}

# EC2 Wordpress Instance Type
variable "ec2_wordpress_type" {
    type = map(string)
    default = {
        "default" = "t2.micro"
        "dev"     = "t2.micro"
    }
}

# EC2 Wordpress Instance Quantity
variable "ec2_wordpress_quantity" {
    type = map(number)
    default = {
        "default" = 1
        "dev"     = 1
    }
}

# EC2 Wordpress Instance Name
variable "ec2_wordpress_name" {
    type = map(string)
    default = {
        "default" = "EC2-ITM-Wordpress-Default"
        "dev"     = "EC2-ITM-Wordpress-Dev"
    }
}

# EC2 Wordpress User_Data
variable "ec2_wordpress_user_data" {
    type = map(string)
    default = {
        "default" = <<EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
echo "<h1>Hello from EC2 - Default Environment</h1>" > /var/www/html/index.html
EOF
        "dev" = <<EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
echo "<h1>Hello from EC2 - Dev Environment</h1>" > /var/www/html/index.html
EOF
    }
}