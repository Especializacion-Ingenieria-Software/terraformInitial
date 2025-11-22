output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.VPCITMIacVScode.id
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC"
  value       = aws_vpc.VPCITMIacVScode.cidr_block
}

output "subnet_front_1_id" {
  description = "The ID of frontend subnet 1"
  value       = aws_subnet.SUBNET_ITMIaC_1_VSCode.id
}

output "subnet_front_2_id" {
  description = "The ID of frontend subnet 2"
  value       = aws_subnet.SUBNET_ITMIaC_2_VSCode.id
}

output "subnet_back_1_id" {
  description = "The ID of backend subnet 1"
  value       = aws_subnet.SUBNET_ITMIaC_3_VSCode.id
}

output "subnet_back_2_id" {
  description = "The ID of backend subnet 2"
  value       = aws_subnet.SUBNET_ITMIaC_4_VSCode.id
}

output "subnet_db_1_id" {
  description = "The ID of database subnet 1"
  value       = aws_subnet.SUBNET_ITMIaC_5_VSCode.id
}

output "subnet_db_2_id" {
  description = "The ID of database subnet 2"
  value       = aws_subnet.SUBNET_ITMIaC_6_VSCode.id
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.IG_ITMIaC_VSCode.id
}

output "route_table_id" {
  description = "The ID of the main route table"
  value       = aws_route_table.RT_ITMIaC_VSCode.id
}

output "network_acl_id" {
  description = "The ID of the Network ACL"
  value       = aws_network_acl.NACL_ITM_VSCode_Public.id
}
