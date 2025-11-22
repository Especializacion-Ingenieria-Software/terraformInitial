terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "ppmarl1.terraform.itm"
    key = "kubernetes/kubernetes.tfstate"
    encrypt = true
    region = "us-east-1"
    #shared_credentials_files = ["${var.shared_credentials_file}"]
    shared_credentials_files = ["$HOME/.aws/credentials"]
    profile = "default"
    
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "${var.aws_region}"
  shared_credentials_files = ["${var.shared_credentials_file}"]
  profile = "${var.aws_profile}"
}
