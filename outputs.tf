############# VPC Outputs ##############
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = module.vpc.vpc_cidr
}

output "subnet_front_1_id" {
  description = "Frontend Subnet 1 ID"
  value       = module.vpc.subnet_front_1_id
}

output "subnet_front_2_id" {
  description = "Frontend Subnet 2 ID"
  value       = module.vpc.subnet_front_2_id
}

############# EC2 Outputs ##############
output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = module.ec2_wordpress.ec2_wordpress_id
}

output "ec2_public_ip" {
  description = "EC2 Instance Public IP"
  value       = module.ec2_wordpress.ec2_wordpress_public_ip
}

output "ec2_web_url" {
  description = "EC2 Web URL"
  value       = "http://${module.ec2_wordpress.ec2_wordpress_public_ip[0]}"
}
