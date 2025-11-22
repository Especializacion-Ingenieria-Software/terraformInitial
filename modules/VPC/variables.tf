variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name for the VPC"
  type        = string
  default     = "VPCITMIacVScode"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Owner tag"
  type        = string
  default     = "MDPP"
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "subnet_1_cidr" {
  description = "CIDR block for subnet 1 (Front 1)"
  type        = string
}

variable "subnet_2_cidr" {
  description = "CIDR block for subnet 2 (Front 2)"
  type        = string
}

variable "subnet_3_cidr" {
  description = "CIDR block for subnet 3 (Back 1)"
  type        = string
}

variable "subnet_4_cidr" {
  description = "CIDR block for subnet 4 (Back 2)"
  type        = string
}

variable "subnet_5_cidr" {
  description = "CIDR block for subnet 5 (DB 1)"
  type        = string
}

variable "subnet_6_cidr" {
  description = "CIDR block for subnet 6 (DB 2)"
  type        = string
}
