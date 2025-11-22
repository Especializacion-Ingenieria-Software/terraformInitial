############# VPC Module ##############
module "vpc" {
  source = "./modules/VPC"

  vpc_cidr     = var.vpc_cdir[terraform.workspace]
  vpc_name     = var.vpc_name[terraform.workspace]
  environment  = terraform.workspace
  owner        = "MDPP"

  subnet_1_cidr = var.subnet_1_cidr[terraform.workspace]
  subnet_2_cidr = var.subnet_2_cidr[terraform.workspace]
  subnet_3_cidr = var.subnet_3_cidr[terraform.workspace]
  subnet_4_cidr = var.subnet_4_cidr[terraform.workspace]
  subnet_5_cidr = var.subnet_5_cidr[terraform.workspace]
  subnet_6_cidr = var.subnet_6_cidr[terraform.workspace]

  availability_zones = ["us-east-1a", "us-east-1b"]
}

############# EC2 Module ##############
module "ec2_wordpress" {
  source = "./modules/EC2"

  vpc_id                    = module.vpc.vpc_id
  aws_keypair               = var.aws_keypair[terraform.workspace]
  ec2_wordpress_ami         = var.ec2_wordpress_ami[terraform.workspace]
  ec2_wordpress_type        = var.ec2_wordpress_type[terraform.workspace]
  ec2_wordpress_quantity    = var.ec2_wordpress_quantity[terraform.workspace]
  ec2_wordpress_name        = var.ec2_wordpress_name[terraform.workspace]
  ec2_wordpress_subnet_id   = module.vpc.subnet_front_1_id
  ec2_wordpress_user_data   = var.ec2_wordpress_user_data[terraform.workspace]
}