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

variable "vpc_cdir"{
    default = "192.168.16.0/24"
}

variable "subnet_1_cidr" {
    default = "192.168.16.0/27"
}

variable "subnet_2_cidr" {
    default = "192.168.16.32/27"
}